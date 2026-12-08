PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["button"]
        2 JUMPIFNOTEQKS                    R2 K1 ["right"] ; [+3]
        4 LOADN                            R1 1
        5 RETURN                           R1 1
        6 LOADN                            R1 0
        7 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R3 R1 K0 ["applyInset"]
        2 JUMPIFNOT                        R3 ; [+6]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["withInset"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 RETURN                           R2 1
        9 MOVE                             R2 R0
       10 RETURN                           R2 1

PROTO_2:
        0 GETTABLEKS                       R3 R1 K0 ["position"]
        2 JUMPIFNOT                        R3 ; [+8]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["getPositionIn"]
        6 MOVE                             R3 R0
        7 GETTABLEKS                       R4 R1 K0 ["position"]
        9 CALL                             R2 2 1
       10 JUMP                             ; [+5]
       11 GETUPVAL                         R2 0
       12 GETTABLEKS                       R2 R2 K2 ["getCenter"]
       14 MOVE                             R3 R0
       15 CALL                             R2 1 1
       16 GETTABLEKS                       R4 R1 K3 ["applyInset"]
       18 JUMPIFNOT                        R4 ; [+6]
       19 GETUPVAL                         R3 0
       20 GETTABLEKS                       R3 R3 K4 ["withInset"]
       22 MOVE                             R4 R2
       23 CALL                             R3 1 1
       24 RETURN                           R3 1
       25 MOVE                             R3 R2
       26 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["WaitForInputEventsProcessed"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R5 R0 K0 ["X"]
        3 GETTABLEKS                       R6 R0 K1 ["Y"]
        5 GETTABLEKS                       R8 R2 K2 ["button"]
        7 JUMPIFNOTEQKS                    R8 K3 ["right"] ; [+3]
        9 LOADN                            R7 1
       10 JUMP                             ; [+1]
       11 LOADN                            R7 0
       12 MOVE                             R8 R1
       13 GETTABLEKS                       R9 R2 K4 ["window"]
       15 LOADN                            R10 0
       16 NAMECALL                         R3 R3 K5 ["SendMouseButtonEvent"]
       18 CALL                             R3 7 0
       19 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R5 R0 K0 ["X"]
        3 GETTABLEKS                       R6 R0 K1 ["Y"]
        5 GETTABLEKS                       R8 R2 K2 ["button"]
        7 JUMPIFNOTEQKS                    R8 K3 ["right"] ; [+3]
        9 LOADN                            R7 1
       10 JUMP                             ; [+1]
       11 LOADN                            R7 0
       12 MOVE                             R8 R1
       13 GETTABLEKS                       R9 R2 K4 ["window"]
       15 LOADN                            R10 0
       16 NAMECALL                         R3 R3 K5 ["SendMouseButtonEvent"]
       18 CALL                             R3 7 0
       19 GETUPVAL                         R3 0
       20 NAMECALL                         R3 R3 K6 ["WaitForInputEventsProcessed"]
       22 CALL                             R3 1 0
       23 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R4 R0 K0 ["X"]
        3 GETTABLEKS                       R5 R0 K1 ["Y"]
        5 GETTABLEKS                       R6 R1 K2 ["window"]
        7 NAMECALL                         R2 R2 K3 ["SendMouseMoveEvent"]
        9 CALL                             R2 4 0
       10 GETUPVAL                         R2 0
       11 NAMECALL                         R2 R2 K4 ["WaitForInputEventsProcessed"]
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_7:
        0 LOADN                            R4 1
        1 GETTABLEKS                       R6 R2 K1 ["dragSteps"]
        3 ORK                              R5 R6 K0 [12]
        4 FASTCALL2                        MATH_MAX R4 R5 ; [+3]
        6 GETIMPORT                        R3 K4 [math.max]
        8 CALL                             R3 2 1
        9 GETTABLEKS                       R4 R2 K5 ["duration"]
       11 LOADB                            R5 0
       12 JUMPIFEQKNIL                     R4 ; [+6]
       14 LOADN                            R6 0
       15 JUMPIFLT                         R6 R4 ; [+2]
       17 LOADB                            R5 0 +1
       18 LOADB                            R5 1
       19 GETUPVAL                         R6 0
       20 GETTABLEKS                       R8 R0 K6 ["X"]
       22 GETTABLEKS                       R9 R0 K7 ["Y"]
       24 GETTABLEKS                       R10 R2 K8 ["window"]
       26 NAMECALL                         R6 R6 K9 ["SendMouseMoveEvent"]
       28 CALL                             R6 4 0
       29 GETUPVAL                         R6 0
       30 NAMECALL                         R6 R6 K10 ["WaitForInputEventsProcessed"]
       32 CALL                             R6 1 0
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R8 R0 K6 ["X"]
       36 GETTABLEKS                       R9 R0 K7 ["Y"]
       38 GETTABLEKS                       R11 R2 K11 ["button"]
       40 JUMPIFNOTEQKS                    R11 K12 ["right"] ; [+3]
       42 LOADN                            R10 1
       43 JUMP                             ; [+1]
       44 LOADN                            R10 0
       45 LOADB                            R11 1
       46 GETTABLEKS                       R12 R2 K8 ["window"]
       48 LOADN                            R13 0
       49 NAMECALL                         R6 R6 K13 ["SendMouseButtonEvent"]
       51 CALL                             R6 7 0
       52 GETUPVAL                         R6 0
       53 NAMECALL                         R6 R6 K10 ["WaitForInputEventsProcessed"]
       55 CALL                             R6 1 0
       56 GETIMPORT                        R6 K16 [os.clock]
       58 CALL                             R6 0 1
       59 LOADN                            R9 1
       60 MOVE                             R7 R3
       61 LOADN                            R8 1
       62 FORNPREP                         R7
       63 MOVE                             R12 R1
       64 DIV                              R13 R9 R3
       65 NAMECALL                         R10 R0 K17 ["Lerp"]
       67 CALL                             R10 3 1
       68 GETUPVAL                         R11 0
       69 GETTABLEKS                       R13 R10 K6 ["X"]
       71 GETTABLEKS                       R14 R10 K7 ["Y"]
       73 GETTABLEKS                       R15 R2 K8 ["window"]
       75 NAMECALL                         R11 R11 K9 ["SendMouseMoveEvent"]
       77 CALL                             R11 4 0
       78 GETUPVAL                         R11 0
       79 NAMECALL                         R11 R11 K10 ["WaitForInputEventsProcessed"]
       81 CALL                             R11 1 0
       82 JUMPIFNOT                        R5 ; [+14]
       83 DIV                              R13 R9 R3
       84 MUL                              R12 R4 R13
       85 ADD                              R11 R6 R12
       86 GETIMPORT                        R12 K16 [os.clock]
       88 CALL                             R12 0 1
       89 SUB                              R10 R11 R12
       90 LOADN                            R11 0
       91 JUMPIFNOTLT                      R11 R10 ; [+5]
       93 GETIMPORT                        R11 K20 [task.wait]
       95 MOVE                             R12 R10
       96 CALL                             R11 1 0
       97 FORNLOOP                         R7
       98 GETUPVAL                         R7 0
       99 GETTABLEKS                       R9 R1 K6 ["X"]
      101 GETTABLEKS                       R10 R1 K7 ["Y"]
      103 GETTABLEKS                       R11 R2 K8 ["window"]
      105 NAMECALL                         R7 R7 K9 ["SendMouseMoveEvent"]
      107 CALL                             R7 4 0
      108 GETUPVAL                         R7 0
      109 NAMECALL                         R7 R7 K10 ["WaitForInputEventsProcessed"]
      111 CALL                             R7 1 0
      112 GETUPVAL                         R7 0
      113 GETTABLEKS                       R9 R1 K6 ["X"]
      115 GETTABLEKS                       R10 R1 K7 ["Y"]
      117 GETTABLEKS                       R12 R2 K11 ["button"]
      119 JUMPIFNOTEQKS                    R12 K12 ["right"] ; [+3]
      121 LOADN                            R11 1
      122 JUMP                             ; [+1]
      123 LOADN                            R11 0
      124 LOADB                            R12 0
      125 GETTABLEKS                       R13 R2 K8 ["window"]
      127 LOADN                            R14 0
      128 NAMECALL                         R7 R7 K13 ["SendMouseButtonEvent"]
      130 CALL                             R7 7 0
      131 GETUPVAL                         R7 0
      132 NAMECALL                         R7 R7 K10 ["WaitForInputEventsProcessed"]
      134 CALL                             R7 1 0
      135 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R2 R1 K0 ["scrollIntoView"]
        2 JUMPIFEQKB                       R2 FALSE ; [+9]
        4 GETUPVAL                         R3 0
        5 MOVE                             R4 R0
        6 GETTABLEKS                       R5 R0 K1 ["Parent"]
        8 FASTPCALL                        pcall 3 ; [+2]
        9 GETIMPORT                        R2 K3 [pcall]
       11 CALL                             R2 3 0
       12 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R2 R1 K0 ["splitPressAndRelease"]
        2 JUMPIFNOT                        R2 ; [+47]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R4 R0 K1 ["X"]
        6 GETTABLEKS                       R5 R0 K2 ["Y"]
        8 GETTABLEKS                       R7 R1 K3 ["button"]
       10 JUMPIFNOTEQKS                    R7 K4 ["right"] ; [+3]
       12 LOADN                            R6 1
       13 JUMP                             ; [+1]
       14 LOADN                            R6 0
       15 LOADB                            R7 1
       16 GETTABLEKS                       R8 R1 K5 ["window"]
       18 LOADN                            R9 0
       19 NAMECALL                         R2 R2 K6 ["SendMouseButtonEvent"]
       21 CALL                             R2 7 0
       22 GETUPVAL                         R2 0
       23 NAMECALL                         R2 R2 K7 ["WaitForInputEventsProcessed"]
       25 CALL                             R2 1 0
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R4 R0 K1 ["X"]
       29 GETTABLEKS                       R5 R0 K2 ["Y"]
       31 GETTABLEKS                       R7 R1 K3 ["button"]
       33 JUMPIFNOTEQKS                    R7 K4 ["right"] ; [+3]
       35 LOADN                            R6 1
       36 JUMP                             ; [+1]
       37 LOADN                            R6 0
       38 LOADB                            R7 0
       39 GETTABLEKS                       R8 R1 K5 ["window"]
       41 LOADN                            R9 0
       42 NAMECALL                         R2 R2 K6 ["SendMouseButtonEvent"]
       44 CALL                             R2 7 0
       45 GETUPVAL                         R2 0
       46 NAMECALL                         R2 R2 K7 ["WaitForInputEventsProcessed"]
       48 CALL                             R2 1 0
       49 RETURN                           R0 0
       50 GETUPVAL                         R2 0
       51 GETTABLEKS                       R4 R0 K1 ["X"]
       53 GETTABLEKS                       R5 R0 K2 ["Y"]
       55 GETTABLEKS                       R7 R1 K3 ["button"]
       57 JUMPIFNOTEQKS                    R7 K4 ["right"] ; [+3]
       59 LOADN                            R6 1
       60 JUMP                             ; [+1]
       61 LOADN                            R6 0
       62 LOADB                            R7 1
       63 GETTABLEKS                       R8 R1 K5 ["window"]
       65 LOADN                            R9 0
       66 NAMECALL                         R2 R2 K6 ["SendMouseButtonEvent"]
       68 CALL                             R2 7 0
       69 GETUPVAL                         R2 0
       70 GETTABLEKS                       R4 R0 K1 ["X"]
       72 GETTABLEKS                       R5 R0 K2 ["Y"]
       74 GETTABLEKS                       R7 R1 K3 ["button"]
       76 JUMPIFNOTEQKS                    R7 K4 ["right"] ; [+3]
       78 LOADN                            R6 1
       79 JUMP                             ; [+1]
       80 LOADN                            R6 0
       81 LOADB                            R7 0
       82 GETTABLEKS                       R8 R1 K5 ["window"]
       84 LOADN                            R9 0
       85 NAMECALL                         R2 R2 K6 ["SendMouseButtonEvent"]
       87 CALL                             R2 7 0
       88 GETUPVAL                         R2 0
       89 NAMECALL                         R2 R2 K7 ["WaitForInputEventsProcessed"]
       91 CALL                             R2 1 0
       92 RETURN                           R0 0

PROTO_10:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R2 K0 ["scrollIntoView"]
        6 JUMPIFEQKB                       R3 FALSE ; [+9]
        8 GETUPVAL                         R4 0
        9 MOVE                             R5 R0
       10 GETTABLEKS                       R6 R0 K1 ["Parent"]
       12 FASTPCALL                        pcall 3 ; [+2]
       13 GETIMPORT                        R3 K3 [pcall]
       15 CALL                             R3 3 0
       16 GETUPVAL                         R3 1
       17 NAMECALL                         R3 R3 K4 ["WaitForInputEventsProcessed"]
       19 CALL                             R3 1 0
       20 GETTABLEKS                       R5 R2 K5 ["position"]
       22 JUMPIFNOT                        R5 ; [+8]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K6 ["getPositionIn"]
       26 MOVE                             R5 R0
       27 GETTABLEKS                       R6 R2 K5 ["position"]
       29 CALL                             R4 2 1
       30 JUMP                             ; [+5]
       31 GETUPVAL                         R4 2
       32 GETTABLEKS                       R4 R4 K7 ["getCenter"]
       34 MOVE                             R5 R0
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R2 K8 ["applyInset"]
       38 JUMPIFNOT                        R5 ; [+7]
       39 GETUPVAL                         R5 2
       40 GETTABLEKS                       R5 R5 K9 ["withInset"]
       42 MOVE                             R6 R4
       43 CALL                             R5 1 1
       44 MOVE                             R3 R5
       45 JUMP                             ; [+1]
       46 MOVE                             R3 R4
       47 GETUPVAL                         R4 1
       48 GETTABLEKS                       R6 R3 K10 ["X"]
       50 GETTABLEKS                       R7 R3 K11 ["Y"]
       52 GETTABLEKS                       R8 R2 K12 ["window"]
       54 NAMECALL                         R4 R4 K13 ["SendMouseMoveEvent"]
       56 CALL                             R4 4 0
       57 GETUPVAL                         R4 1
       58 NAMECALL                         R4 R4 K4 ["WaitForInputEventsProcessed"]
       60 CALL                             R4 1 0
       61 RETURN                           R0 0

PROTO_11:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R4 R2 K0 ["applyInset"]
        6 JUMPIFNOT                        R4 ; [+6]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["withInset"]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R6 R3 K2 ["X"]
       17 GETTABLEKS                       R7 R3 K3 ["Y"]
       19 GETTABLEKS                       R8 R2 K4 ["window"]
       21 NAMECALL                         R4 R4 K5 ["SendMouseMoveEvent"]
       23 CALL                             R4 4 0
       24 GETUPVAL                         R4 1
       25 NAMECALL                         R4 R4 K6 ["WaitForInputEventsProcessed"]
       27 CALL                             R4 1 0
       28 RETURN                           R0 0

PROTO_12:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R4 R2 K0 ["applyInset"]
        6 JUMPIFNOT                        R4 ; [+6]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["withInset"]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R6 R3 K2 ["X"]
       17 GETTABLEKS                       R7 R3 K3 ["Y"]
       19 GETTABLEKS                       R9 R2 K4 ["button"]
       21 JUMPIFNOTEQKS                    R9 K5 ["right"] ; [+3]
       23 LOADN                            R8 1
       24 JUMP                             ; [+1]
       25 LOADN                            R8 0
       26 LOADB                            R9 0
       27 GETTABLEKS                       R10 R2 K6 ["window"]
       29 LOADN                            R11 0
       30 NAMECALL                         R4 R4 K7 ["SendMouseButtonEvent"]
       32 CALL                             R4 7 0
       33 GETUPVAL                         R4 1
       34 NAMECALL                         R4 R4 K8 ["WaitForInputEventsProcessed"]
       36 CALL                             R4 1 0
       37 RETURN                           R0 0

PROTO_13:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R4 R2 K0 ["applyInset"]
        6 JUMPIFNOT                        R4 ; [+6]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["withInset"]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R6 R3 K2 ["X"]
       17 GETTABLEKS                       R7 R3 K3 ["Y"]
       19 GETTABLEKS                       R9 R2 K4 ["button"]
       21 JUMPIFNOTEQKS                    R9 K5 ["right"] ; [+3]
       23 LOADN                            R8 1
       24 JUMP                             ; [+1]
       25 LOADN                            R8 0
       26 LOADB                            R9 1
       27 GETTABLEKS                       R10 R2 K6 ["window"]
       29 LOADN                            R11 0
       30 NAMECALL                         R4 R4 K7 ["SendMouseButtonEvent"]
       32 CALL                             R4 7 0
       33 GETUPVAL                         R4 1
       34 NAMECALL                         R4 R4 K8 ["WaitForInputEventsProcessed"]
       36 CALL                             R4 1 0
       37 RETURN                           R0 0

PROTO_14:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R4 R2 K0 ["applyInset"]
        6 JUMPIFNOT                        R4 ; [+6]
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["withInset"]
       10 MOVE                             R4 R0
       11 CALL                             R3 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R3 R0
       14 GETUPVAL                         R4 1
       15 MOVE                             R5 R3
       16 MOVE                             R6 R2
       17 CALL                             R4 2 0
       18 RETURN                           R0 0

PROTO_15:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 GETTABLEKS                       R3 R2 K0 ["scrollIntoView"]
        6 JUMPIFEQKB                       R3 FALSE ; [+9]
        8 GETUPVAL                         R4 0
        9 MOVE                             R5 R0
       10 GETTABLEKS                       R6 R0 K1 ["Parent"]
       12 FASTPCALL                        pcall 3 ; [+2]
       13 GETIMPORT                        R3 K3 [pcall]
       15 CALL                             R3 3 0
       16 GETUPVAL                         R3 1
       17 NAMECALL                         R3 R3 K4 ["WaitForInputEventsProcessed"]
       19 CALL                             R3 1 0
       20 GETTABLEKS                       R5 R2 K5 ["position"]
       22 JUMPIFNOT                        R5 ; [+8]
       23 GETUPVAL                         R4 2
       24 GETTABLEKS                       R4 R4 K6 ["getPositionIn"]
       26 MOVE                             R5 R0
       27 GETTABLEKS                       R6 R2 K5 ["position"]
       29 CALL                             R4 2 1
       30 JUMP                             ; [+5]
       31 GETUPVAL                         R4 2
       32 GETTABLEKS                       R4 R4 K7 ["getCenter"]
       34 MOVE                             R5 R0
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R2 K8 ["applyInset"]
       38 JUMPIFNOT                        R5 ; [+7]
       39 GETUPVAL                         R5 2
       40 GETTABLEKS                       R5 R5 K9 ["withInset"]
       42 MOVE                             R6 R4
       43 CALL                             R5 1 1
       44 MOVE                             R3 R5
       45 JUMP                             ; [+1]
       46 MOVE                             R3 R4
       47 GETUPVAL                         R5 1
       48 GETTABLEKS                       R7 R3 K10 ["X"]
       50 GETTABLEKS                       R8 R3 K11 ["Y"]
       52 GETTABLEKS                       R9 R2 K12 ["window"]
       54 NAMECALL                         R5 R5 K13 ["SendMouseMoveEvent"]
       56 CALL                             R5 4 0
       57 GETUPVAL                         R5 1
       58 NAMECALL                         R5 R5 K4 ["WaitForInputEventsProcessed"]
       60 CALL                             R5 1 0
       61 GETTABLEKS                       R4 R0 K1 ["Parent"]
       63 JUMPIF                           R4 ; [+11]
       64 GETIMPORT                        R4 K15 [error]
       66 LOADK                            R5 K16 ["clickElement: %* was unparented before the press, so there is nothing to click"]
       67 NAMECALL                         R7 R0 K17 ["GetFullName"]
       69 CALL                             R7 1 1
       70 NAMECALL                         R5 R5 K18 ["format"]
       72 CALL                             R5 2 1
       73 LOADN                            R6 2
       74 CALL                             R4 2 0
       75 GETTABLEKS                       R5 R2 K5 ["position"]
       77 JUMPIFNOT                        R5 ; [+8]
       78 GETUPVAL                         R4 2
       79 GETTABLEKS                       R4 R4 K6 ["getPositionIn"]
       81 MOVE                             R5 R0
       82 GETTABLEKS                       R6 R2 K5 ["position"]
       84 CALL                             R4 2 1
       85 JUMP                             ; [+5]
       86 GETUPVAL                         R4 2
       87 GETTABLEKS                       R4 R4 K7 ["getCenter"]
       89 MOVE                             R5 R0
       90 CALL                             R4 1 1
       91 GETTABLEKS                       R5 R2 K8 ["applyInset"]
       93 JUMPIFNOT                        R5 ; [+7]
       94 GETUPVAL                         R5 2
       95 GETTABLEKS                       R5 R5 K9 ["withInset"]
       97 MOVE                             R6 R4
       98 CALL                             R5 1 1
       99 MOVE                             R3 R5
      100 JUMP                             ; [+1]
      101 MOVE                             R3 R4
      102 GETUPVAL                         R4 3
      103 MOVE                             R5 R3
      104 MOVE                             R6 R2
      105 CALL                             R4 2 0
      106 RETURN                           R0 0

PROTO_16:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R4 R3 K0 ["scrollIntoView"]
        6 JUMPIFEQKB                       R4 FALSE ; [+9]
        8 GETUPVAL                         R5 0
        9 MOVE                             R6 R0
       10 GETTABLEKS                       R7 R0 K1 ["Parent"]
       12 FASTPCALL                        pcall 3 ; [+2]
       13 GETIMPORT                        R4 K3 [pcall]
       15 CALL                             R4 3 0
       16 GETUPVAL                         R4 1
       17 NAMECALL                         R4 R4 K4 ["WaitForInputEventsProcessed"]
       19 CALL                             R4 1 0
       20 GETTABLEKS                       R6 R3 K5 ["position"]
       22 JUMPIFNOT                        R6 ; [+8]
       23 GETUPVAL                         R5 2
       24 GETTABLEKS                       R5 R5 K6 ["getPositionIn"]
       26 MOVE                             R6 R0
       27 GETTABLEKS                       R7 R3 K5 ["position"]
       29 CALL                             R5 2 1
       30 JUMP                             ; [+5]
       31 GETUPVAL                         R5 2
       32 GETTABLEKS                       R5 R5 K7 ["getCenter"]
       34 MOVE                             R6 R0
       35 CALL                             R5 1 1
       36 GETTABLEKS                       R6 R3 K8 ["applyInset"]
       38 JUMPIFNOT                        R6 ; [+7]
       39 GETUPVAL                         R6 2
       40 GETTABLEKS                       R6 R6 K9 ["withInset"]
       42 MOVE                             R7 R5
       43 CALL                             R6 1 1
       44 MOVE                             R4 R6
       45 JUMP                             ; [+1]
       46 MOVE                             R4 R5
       47 GETUPVAL                         R5 3
       48 MOVE                             R6 R4
       49 ADD                              R7 R4 R1
       50 MOVE                             R8 R3
       51 CALL                             R5 3 0
       52 RETURN                           R0 0

PROTO_17:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 NEWTABLE                         R3 0 0
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R6 R3 K0 ["applyInset"]
        7 JUMPIFNOT                        R6 ; [+6]
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K1 ["withInset"]
       11 MOVE                             R6 R0
       12 CALL                             R5 1 1
       13 JUMP                             ; [+1]
       14 MOVE                             R5 R0
       15 GETTABLEKS                       R7 R3 K0 ["applyInset"]
       17 JUMPIFNOT                        R7 ; [+6]
       18 GETUPVAL                         R6 1
       19 GETTABLEKS                       R6 R6 K1 ["withInset"]
       21 MOVE                             R7 R1
       22 CALL                             R6 1 1
       23 JUMP                             ; [+1]
       24 MOVE                             R6 R1
       25 MOVE                             R7 R3
       26 CALL                             R4 3 0
       27 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["WaitForInputEventsProcessed"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_19:
        0 MOVE                             R3 R2
        1 JUMPIF                           R3 ; [+2]
        2 NEWTABLE                         R3 0 0
        4 GETTABLEKS                       R5 R3 K0 ["applyInset"]
        6 JUMPIFNOT                        R5 ; [+6]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K1 ["withInset"]
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 JUMP                             ; [+1]
       13 MOVE                             R4 R0
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R7 R4 K2 ["X"]
       17 GETTABLEKS                       R8 R4 K3 ["Y"]
       19 MOVE                             R9 R1
       20 GETTABLEKS                       R10 R3 K4 ["window"]
       22 NAMECALL                         R5 R5 K5 ["SendMouseWheelEvent"]
       24 CALL                             R5 5 0
       25 GETUPVAL                         R5 1
       26 NAMECALL                         R5 R5 K6 ["WaitForInputEventsProcessed"]
       28 CALL                             R5 1 0
       29 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["VirtualInputManager"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETIMPORT                        R2 K7 [script]
       11 GETTABLEKS                       R2 R2 K8 ["Parent"]
       13 GETTABLEKS                       R2 R2 K9 ["geometry"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETIMPORT                        R3 K7 [script]
       20 GETTABLEKS                       R3 R3 K8 ["Parent"]
       22 GETTABLEKS                       R3 R3 K10 ["scrollIntoView"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETIMPORT                        R4 K7 [script]
       29 GETTABLEKS                       R4 R4 K8 ["Parent"]
       31 GETTABLEKS                       R4 R4 K11 ["types"]
       33 CALL                             R3 1 1
       34 NEWTABLE                         R4 16 0
       36 DUPCLOSURE                       R5 K12 [PROTO_0]
       37 DUPCLOSURE                       R6 K13 [PROTO_1]
       38 CAPTURE                          VAL R1
       39 DUPCLOSURE                       R7 K14 [PROTO_2]
       40 CAPTURE                          VAL R1
       41 DUPCLOSURE                       R8 K15 [PROTO_3]
       42 CAPTURE                          VAL R0
       43 DUPCLOSURE                       R9 K16 [PROTO_4]
       44 CAPTURE                          VAL R0
       45 DUPCLOSURE                       R10 K17 [PROTO_5]
       46 CAPTURE                          VAL R0
       47 DUPCLOSURE                       R11 K18 [PROTO_6]
       48 CAPTURE                          VAL R0
       49 DUPCLOSURE                       R12 K19 [PROTO_7]
       50 CAPTURE                          VAL R0
       51 DUPCLOSURE                       R13 K20 [PROTO_8]
       52 CAPTURE                          VAL R2
       53 DUPCLOSURE                       R14 K21 [PROTO_9]
       54 CAPTURE                          VAL R0
       55 DUPCLOSURE                       R15 K22 [PROTO_10]
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R0
       58 CAPTURE                          VAL R1
       59 SETTABLEKS                       R15 R4 K23 ["hoverElement"]
       61 DUPCLOSURE                       R15 K24 [PROTO_11]
       62 CAPTURE                          VAL R1
       63 CAPTURE                          VAL R0
       64 SETTABLEKS                       R15 R4 K25 ["moveMouse"]
       66 DUPCLOSURE                       R15 K26 [PROTO_12]
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R0
       69 SETTABLEKS                       R15 R4 K27 ["mouseUpAt"]
       71 DUPCLOSURE                       R15 K28 [PROTO_13]
       72 CAPTURE                          VAL R1
       73 CAPTURE                          VAL R0
       74 SETTABLEKS                       R15 R4 K29 ["mouseDownAt"]
       76 DUPCLOSURE                       R15 K30 [PROTO_14]
       77 CAPTURE                          VAL R1
       78 CAPTURE                          VAL R14
       79 SETTABLEKS                       R15 R4 K31 ["clickAt"]
       81 DUPCLOSURE                       R15 K32 [PROTO_15]
       82 CAPTURE                          VAL R2
       83 CAPTURE                          VAL R0
       84 CAPTURE                          VAL R1
       85 CAPTURE                          VAL R14
       86 SETTABLEKS                       R15 R4 K33 ["clickElement"]
       88 DUPCLOSURE                       R15 K34 [PROTO_16]
       89 CAPTURE                          VAL R2
       90 CAPTURE                          VAL R0
       91 CAPTURE                          VAL R1
       92 CAPTURE                          VAL R12
       93 SETTABLEKS                       R15 R4 K35 ["dragElementBy"]
       95 DUPCLOSURE                       R15 K36 [PROTO_17]
       96 CAPTURE                          VAL R12
       97 CAPTURE                          VAL R1
       98 SETTABLEKS                       R15 R4 K37 ["dragBetween"]
      100 DUPCLOSURE                       R15 K38 [PROTO_18]
      101 CAPTURE                          VAL R0
      102 SETTABLEKS                       R15 R4 K39 ["waitForInputEventsProcessed"]
      104 DUPCLOSURE                       R15 K40 [PROTO_19]
      105 CAPTURE                          VAL R1
      106 CAPTURE                          VAL R0
      107 SETTABLEKS                       R15 R4 K41 ["scrollWheel"]
      109 RETURN                           R4 1
