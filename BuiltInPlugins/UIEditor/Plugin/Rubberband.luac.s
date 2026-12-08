PROTO_0:
        0 GETIMPORT                        R3 K2 [Instance.new]
        2 LOADK                            R4 K3 ["Frame"]
        3 MOVE                             R5 R0
        4 CALL                             R3 2 1
        5 SETTABLEKS                       R1 R3 K4 ["BorderSizePixel"]
        7 SETTABLEKS                       R2 R3 K5 ["BackgroundColor3"]
        9 RETURN                           R3 1

PROTO_1:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["ScreenGui"]
        3 GETUPVAL                         R2 1
        4 LOADK                            R4 K4 ["Rubberband"]
        5 NAMECALL                         R2 R2 K5 ["findOrCreateFolder"]
        7 CALL                             R2 2 -1
        8 CALL                             R0 -1 1
        9 SETUPVAL                         R0 0
       10 GETUPVAL                         R0 2
       11 GETUPVAL                         R2 0
       12 GETUPVAL                         R3 3
       13 GETIMPORT                        R4 K2 [Instance.new]
       15 LOADK                            R5 K6 ["Frame"]
       16 MOVE                             R6 R2
       17 CALL                             R4 2 1
       18 MOVE                             R1 R4
       19 LOADN                            R4 0
       20 SETTABLEKS                       R4 R1 K7 ["BorderSizePixel"]
       22 SETTABLEKS                       R3 R1 K8 ["BackgroundColor3"]
       24 SETTABLEN                        R1 R0 1
       25 GETUPVAL                         R0 2
       26 GETUPVAL                         R2 0
       27 GETUPVAL                         R3 3
       28 GETIMPORT                        R4 K2 [Instance.new]
       30 LOADK                            R5 K6 ["Frame"]
       31 MOVE                             R6 R2
       32 CALL                             R4 2 1
       33 MOVE                             R1 R4
       34 LOADN                            R4 0
       35 SETTABLEKS                       R4 R1 K7 ["BorderSizePixel"]
       37 SETTABLEKS                       R3 R1 K8 ["BackgroundColor3"]
       39 SETTABLEN                        R1 R0 2
       40 GETUPVAL                         R0 2
       41 GETUPVAL                         R2 0
       42 GETUPVAL                         R3 3
       43 GETIMPORT                        R4 K2 [Instance.new]
       45 LOADK                            R5 K6 ["Frame"]
       46 MOVE                             R6 R2
       47 CALL                             R4 2 1
       48 MOVE                             R1 R4
       49 LOADN                            R4 0
       50 SETTABLEKS                       R4 R1 K7 ["BorderSizePixel"]
       52 SETTABLEKS                       R3 R1 K8 ["BackgroundColor3"]
       54 SETTABLEN                        R1 R0 3
       55 GETUPVAL                         R0 2
       56 GETUPVAL                         R2 0
       57 GETUPVAL                         R3 3
       58 GETIMPORT                        R4 K2 [Instance.new]
       60 LOADK                            R5 K6 ["Frame"]
       61 MOVE                             R6 R2
       62 CALL                             R4 2 1
       63 MOVE                             R1 R4
       64 LOADN                            R4 0
       65 SETTABLEKS                       R4 R1 K7 ["BorderSizePixel"]
       67 SETTABLEKS                       R3 R1 K8 ["BackgroundColor3"]
       69 SETTABLEN                        R1 R0 4
       70 RETURN                           R0 0

PROTO_2:
        0 LOADB                            R2 1
        1 SETUPVAL                         R2 0
        2 SETUPVAL                         R1 1
        3 SETUPVAL                         R1 2
        4 GETUPVAL                         R2 3
        5 JUMPIF                           R2 ; [+2]
        6 GETUPVAL                         R2 4
        7 CALL                             R2 0 0
        8 GETUPVAL                         R2 5
        9 MOVE                             R4 R1
       10 NAMECALL                         R2 R2 K0 ["onRubberbandBegan"]
       12 CALL                             R2 2 0
       13 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 JUMPIF                           R2 ; [+1]
        2 RETURN                           R0 0
        3 SETUPVAL                         R1 1
        4 GETUPVAL                         R3 1
        5 GETUPVAL                         R4 2
        6 SUB                              R2 R3 R4
        7 GETUPVAL                         R4 3
        8 GETTABLEN                        R3 R4 1
        9 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       11 LOADN                            R5 1
       12 GETTABLEKS                       R7 R2 K4 ["Y"]
       14 ADDK                             R6 R7 K3 [1]
       15 CALL                             R4 2 1
       16 SETTABLEKS                       R4 R3 K5 ["Size"]
       18 GETUPVAL                         R4 3
       19 GETTABLEN                        R3 R4 2
       20 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       22 LOADN                            R5 1
       23 GETTABLEKS                       R7 R2 K4 ["Y"]
       25 ADDK                             R6 R7 K3 [1]
       26 CALL                             R4 2 1
       27 SETTABLEKS                       R4 R3 K5 ["Size"]
       29 GETUPVAL                         R4 3
       30 GETTABLEN                        R3 R4 3
       31 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       33 GETTABLEKS                       R6 R2 K6 ["X"]
       35 ADDK                             R5 R6 K3 [1]
       36 LOADN                            R6 1
       37 CALL                             R4 2 1
       38 SETTABLEKS                       R4 R3 K5 ["Size"]
       40 GETUPVAL                         R4 3
       41 GETTABLEN                        R3 R4 4
       42 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       44 GETTABLEKS                       R6 R2 K6 ["X"]
       46 ADDK                             R5 R6 K3 [1]
       47 LOADN                            R6 1
       48 CALL                             R4 2 1
       49 SETTABLEKS                       R4 R3 K5 ["Size"]
       51 GETUPVAL                         R4 3
       52 GETTABLEN                        R3 R4 1
       53 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       55 GETUPVAL                         R5 2
       56 GETTABLEKS                       R5 R5 K6 ["X"]
       58 GETUPVAL                         R6 2
       59 GETTABLEKS                       R6 R6 K4 ["Y"]
       61 CALL                             R4 2 1
       62 SETTABLEKS                       R4 R3 K7 ["Position"]
       64 GETUPVAL                         R4 3
       65 GETTABLEN                        R3 R4 2
       66 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       68 GETUPVAL                         R6 2
       69 GETTABLEKS                       R6 R6 K6 ["X"]
       71 GETTABLEKS                       R7 R2 K6 ["X"]
       73 ADD                              R5 R6 R7
       74 GETUPVAL                         R6 2
       75 GETTABLEKS                       R6 R6 K4 ["Y"]
       77 CALL                             R4 2 1
       78 SETTABLEKS                       R4 R3 K7 ["Position"]
       80 GETUPVAL                         R4 3
       81 GETTABLEN                        R3 R4 3
       82 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       84 GETUPVAL                         R5 2
       85 GETTABLEKS                       R5 R5 K6 ["X"]
       87 GETUPVAL                         R6 2
       88 GETTABLEKS                       R6 R6 K4 ["Y"]
       90 CALL                             R4 2 1
       91 SETTABLEKS                       R4 R3 K7 ["Position"]
       93 GETUPVAL                         R4 3
       94 GETTABLEN                        R3 R4 4
       95 GETIMPORT                        R4 K2 [UDim2.fromOffset]
       97 GETUPVAL                         R5 2
       98 GETTABLEKS                       R5 R5 K6 ["X"]
      100 GETUPVAL                         R7 2
      101 GETTABLEKS                       R7 R7 K4 ["Y"]
      103 GETTABLEKS                       R8 R2 K4 ["Y"]
      105 ADD                              R6 R7 R8
      106 CALL                             R4 2 1
      107 SETTABLEKS                       R4 R3 K7 ["Position"]
      109 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 JUMPIF                           R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 0
        4 SETUPVAL                         R1 0
        5 LOADNIL                          R1
        6 SETUPVAL                         R1 1
        7 GETUPVAL                         R1 2
        8 JUMPIFNOT                        R1 ; [+9]
        9 GETUPVAL                         R1 2
       10 NAMECALL                         R1 R1 K0 ["Destroy"]
       12 CALL                             R1 1 0
       13 LOADNIL                          R1
       14 SETUPVAL                         R1 2
       15 NEWTABLE                         R1 0 0
       17 SETUPVAL                         R1 3
       18 GETUPVAL                         R1 4
       19 NAMECALL                         R1 R1 K1 ["onRubberbandEnded"]
       21 CALL                             R1 1 0
       22 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 RETURN                           R1 2

PROTO_7:
        0 SETUPVAL                         R1 0
        1 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["FFlag"]
        9 CALL                             R0 1 1
       10 GETIMPORT                        R1 K1 [require]
       12 GETIMPORT                        R2 K3 [script]
       14 GETTABLEKS                       R2 R2 K4 ["Parent"]
       16 GETTABLEKS                       R2 R2 K6 ["CoreGuiManager"]
       18 CALL                             R1 1 1
       19 LOADNIL                          R2
       20 LOADB                            R3 0
       21 LOADNIL                          R4
       22 LOADNIL                          R5
       23 LOADNIL                          R6
       24 NEWTABLE                         R7 0 4
       26 GETIMPORT                        R8 K9 [Color3.new]
       28 LOADK                            R9 K10 [0.7019]
       29 LOADK                            R10 K10 [0.7019]
       30 LOADK                            R11 K10 [0.7019]
       31 CALL                             R8 3 1
       32 DUPCLOSURE                       R9 K11 [PROTO_0]
       33 NEWCLOSURE                       R10 P1
       34 CAPTURE                          REF R6
       35 CAPTURE                          VAL R1
       36 CAPTURE                          REF R7
       37 CAPTURE                          VAL R8
       38 NEWTABLE                         R11 8 0
       40 NEWCLOSURE                       R12 P2
       41 CAPTURE                          REF R3
       42 CAPTURE                          REF R4
       43 CAPTURE                          REF R5
       44 CAPTURE                          REF R6
       45 CAPTURE                          VAL R10
       46 CAPTURE                          REF R2
       47 SETTABLEKS                       R12 R11 K12 ["startRubberbandDrag"]
       49 NEWCLOSURE                       R12 P3
       50 CAPTURE                          REF R3
       51 CAPTURE                          REF R5
       52 CAPTURE                          REF R4
       53 CAPTURE                          REF R7
       54 SETTABLEKS                       R12 R11 K13 ["updateRubberband"]
       56 NEWCLOSURE                       R12 P4
       57 CAPTURE                          REF R3
       58 CAPTURE                          REF R4
       59 CAPTURE                          REF R6
       60 CAPTURE                          REF R7
       61 CAPTURE                          REF R2
       62 SETTABLEKS                       R12 R11 K14 ["finishRubberbandDrag"]
       64 NEWCLOSURE                       R12 P5
       65 CAPTURE                          REF R3
       66 SETTABLEKS                       R12 R11 K15 ["isDragInProgress"]
       68 NEWCLOSURE                       R12 P6
       69 CAPTURE                          REF R4
       70 CAPTURE                          REF R5
       71 SETTABLEKS                       R12 R11 K16 ["getBounds"]
       73 NEWCLOSURE                       R12 P7
       74 CAPTURE                          REF R2
       75 SETTABLEKS                       R12 R11 K17 ["setActionMediator"]
       77 CLOSEUPVALS                      R2
       78 RETURN                           R11 1
