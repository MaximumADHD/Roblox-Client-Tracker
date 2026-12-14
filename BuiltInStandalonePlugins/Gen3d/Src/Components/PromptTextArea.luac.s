PROTO_0:
        0 LENGTH                           R2 R1
        1 LENGTH                           R4 R0
        2 ADDK                             R3 R4 K0 [1]
        3 JUMPIFEQ                         R2 R3 ; [+3]
        5 LOADNIL                          R2
        6 RETURN                           R2 1
        7 LOADN                            R4 1
        8 LENGTH                           R2 R1
        9 LOADN                            R3 1
       10 FORNPREP                         R2
       11 FASTCALL3                        STRING_SUB R1 R4 R4
       13 MOVE                             R6 R1
       14 MOVE                             R7 R4
       15 MOVE                             R8 R4
       16 GETIMPORT                        R5 K3 [string.sub]
       18 CALL                             R5 3 1
       19 FASTCALL3                        STRING_SUB R0 R4 R4
       21 MOVE                             R7 R0
       22 MOVE                             R8 R4
       23 MOVE                             R9 R4
       24 GETIMPORT                        R6 K3 [string.sub]
       26 CALL                             R6 3 1
       27 JUMPIFEQ                         R5 R6 ; [+35]
       29 FASTCALL3                        STRING_SUB R1 R4 R4
       31 MOVE                             R6 R1
       32 MOVE                             R7 R4
       33 MOVE                             R8 R4
       34 GETIMPORT                        R5 K3 [string.sub]
       36 CALL                             R5 3 1
       37 JUMPIFEQKS                       R5 K4 ["\n"] ; [+3]
       39 LOADNIL                          R5
       40 RETURN                           R5 1
       41 LOADN                            R8 1
       42 SUBK                             R9 R4 K0 [1]
       43 FASTCALL3                        STRING_SUB R1 R8 R9
       45 MOVE                             R7 R1
       46 GETIMPORT                        R6 K3 [string.sub]
       48 CALL                             R6 3 1
       49 ADDK                             R9 R4 K0 [1]
       50 FASTCALL2                        STRING_SUB R1 R9 ; [+4]
       52 MOVE                             R8 R1
       53 GETIMPORT                        R7 K3 [string.sub]
       55 CALL                             R7 2 1
       56 CONCAT                           R5 R6 R7
       57 JUMPIFNOTEQ                      R5 R0 ; [+3]
       59 MOVE                             R6 R5
       60 RETURN                           R6 1
       61 LOADNIL                          R6
       62 RETURN                           R6 1
       63 FORNLOOP                         R2
       64 LOADNIL                          R2
       65 RETURN                           R2 1

PROTO_1:
        0 NAMECALL                         R1 R0 K0 ["GetDescendants"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 LOADK                            R8 K1 ["TextBox"]
        5 NAMECALL                         R6 R5 K2 ["IsA"]
        7 CALL                             R6 2 1
        8 JUMPIFNOT                        R6 ; [+4]
        9 GETTABLEKS                       R6 R5 K3 ["Visible"]
       11 JUMPIFNOT                        R6 ; [+1]
       12 RETURN                           R5 1
       13 FORGLOOP                         R1 2 ; [-10]
       15 LOADNIL                          R1
       16 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["KeyCode"]
        2 GETIMPORT                        R2 K3 [Enum.KeyCode.Return]
        4 JUMPIFEQ                         R1 R2 ; [+7]
        6 GETTABLEKS                       R1 R0 K0 ["KeyCode"]
        8 GETIMPORT                        R2 K5 [Enum.KeyCode.KeypadEnter]
       10 JUMPIFNOTEQ                      R1 R2 ; [+9]
       12 GETUPVAL                         R1 0
       13 GETIMPORT                        R4 K8 [Enum.ModifierKey.Shift]
       15 NAMECALL                         R2 R0 K9 ["IsModifierKeyDown"]
       17 CALL                             R2 2 1
       18 SETTABLEKS                       R2 R1 K10 ["current"]
       20 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 JUMPIFEQKNIL                     R0 ; [+6]
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K0 ["current"]
        8 JUMPIFNOTEQ                      R0 R1 ; [+2]
       10 RETURN                           R0 0
       11 GETUPVAL                         R1 2
       12 SETTABLEKS                       R0 R1 K0 ["current"]
       14 GETUPVAL                         R1 3
       15 JUMPIFNOT                        R1 ; [+4]
       16 GETUPVAL                         R1 3
       17 NAMECALL                         R1 R1 K1 ["Disconnect"]
       19 CALL                             R1 1 0
       20 GETTABLEKS                       R1 R0 K2 ["InputBegan"]
       22 NEWCLOSURE                       R3 P0
       23 CAPTURE                          UPVAL U4
       24 NAMECALL                         R1 R1 K3 ["Connect"]
       26 CALL                             R1 2 1
       27 SETUPVAL                         R1 3
       28 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOTEQKNIL                  R0 ; [+3]
        5 LOADNIL                          R1
        6 RETURN                           R1 1
        7 LOADNIL                          R1
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          VAL R0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          REF R1
       13 CAPTURE                          UPVAL U3
       14 MOVE                             R3 R2
       15 CALL                             R3 0 0
       16 GETTABLEKS                       R3 R0 K1 ["DescendantAdded"]
       18 MOVE                             R5 R2
       19 NAMECALL                         R3 R3 K2 ["Connect"]
       21 CALL                             R3 2 1
       22 NEWCLOSURE                       R4 P1
       23 CAPTURE                          VAL R3
       24 CAPTURE                          REF R1
       25 CLOSEUPVALS                      R1
       26 RETURN                           R4 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 JUMPIF                           R1 ; [+13]
        4 GETUPVAL                         R1 1
        5 GETIMPORT                        R3 K4 [Enum.KeyCode.LeftShift]
        7 NAMECALL                         R1 R1 K5 ["IsKeyDown"]
        9 CALL                             R1 2 1
       10 JUMPIF                           R1 ; [+6]
       11 GETUPVAL                         R1 1
       12 GETIMPORT                        R3 K7 [Enum.KeyCode.RightShift]
       14 NAMECALL                         R1 R1 K5 ["IsKeyDown"]
       16 CALL                             R1 2 1
       17 JUMPIFNOT                        R1 ; [+2]
       18 LOADNIL                          R2
       19 JUMP                             ; [+6]
       20 GETUPVAL                         R2 2
       21 GETUPVAL                         R3 3
       22 GETTABLEKS                       R3 R3 K0 ["current"]
       24 MOVE                             R4 R0
       25 CALL                             R2 2 1
       26 JUMPIFNOTEQKNIL                  R2 ; [+5]
       28 GETUPVAL                         R3 4
       29 MOVE                             R4 R0
       30 CALL                             R3 1 0
       31 RETURN                           R0 0
       32 GETUPVAL                         R3 5
       33 GETTABLEKS                       R3 R3 K0 ["current"]
       35 JUMPIFNOT                        R3 ; [+2]
       36 SETTABLEKS                       R2 R3 K8 ["Text"]
       38 GETUPVAL                         R4 6
       39 JUMPIFNOT                        R4 ; [+2]
       40 GETUPVAL                         R4 6
       41 CALL                             R4 0 0
       42 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useRef"]
        3 LOADNIL                          R2
        4 CALL                             R1 1 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useRef"]
        8 LOADNIL                          R3
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K0 ["useRef"]
       13 LOADB                            R4 0
       14 CALL                             R3 1 1
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K0 ["useRef"]
       18 GETTABLEKS                       R5 R0 K1 ["text"]
       20 CALL                             R4 1 1
       21 GETTABLEKS                       R5 R0 K1 ["text"]
       23 SETTABLEKS                       R5 R4 K2 ["current"]
       25 GETTABLEKS                       R5 R0 K3 ["onChanged"]
       27 GETTABLEKS                       R6 R0 K4 ["onSubmit"]
       29 GETUPVAL                         R7 0
       30 GETTABLEKS                       R7 R7 K5 ["useEffect"]
       32 NEWCLOSURE                       R8 P0
       33 CAPTURE                          VAL R1
       34 CAPTURE                          UPVAL U1
       35 CAPTURE                          VAL R2
       36 CAPTURE                          VAL R3
       37 NEWTABLE                         R9 0 0
       39 CALL                             R7 2 0
       40 GETUPVAL                         R7 0
       41 GETTABLEKS                       R7 R7 K6 ["useCallback"]
       43 NEWCLOSURE                       R8 P1
       44 CAPTURE                          VAL R3
       45 CAPTURE                          UPVAL U2
       46 CAPTURE                          UPVAL U3
       47 CAPTURE                          VAL R4
       48 CAPTURE                          VAL R5
       49 CAPTURE                          VAL R2
       50 CAPTURE                          VAL R6
       51 NEWTABLE                         R9 0 2
       53 MOVE                             R10 R5
       54 MOVE                             R11 R6
       55 SETLIST                          R9 R10 2 [1]
       57 CALL                             R7 2 1
       58 GETIMPORT                        R8 K9 [table.clone]
       60 MOVE                             R9 R0
       61 CALL                             R8 1 1
       62 LOADNIL                          R9
       63 SETTABLEKS                       R9 R8 K4 ["onSubmit"]
       65 GETUPVAL                         R9 4
       66 GETTABLEKS                       R9 R9 K10 ["getFFlagGen3dMeshGen"]
       68 CALL                             R9 0 1
       69 JUMPIFNOT                        R9 ; [+4]
       70 SETTABLEKS                       R7 R8 K3 ["onChanged"]
       72 SETTABLEKS                       R1 R8 K11 ["inputRef"]
       74 GETUPVAL                         R9 0
       75 GETTABLEKS                       R9 R9 K12 ["createElement"]
       77 GETUPVAL                         R10 5
       78 GETTABLEKS                       R10 R10 K13 ["TextArea"]
       80 MOVE                             R11 R8
       81 CALL                             R9 2 -1
       82 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["UserInputService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["React"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Bin"]
       31 GETTABLEKS                       R5 R5 K14 ["Common"]
       33 GETTABLEKS                       R5 R5 K15 ["defineLuaFlags"]
       35 CALL                             R4 1 1
       36 DUPCLOSURE                       R5 K16 [PROTO_0]
       37 DUPCLOSURE                       R6 K17 [PROTO_1]
       38 DUPCLOSURE                       R7 K18 [PROTO_7]
       39 CAPTURE                          VAL R3
       40 CAPTURE                          VAL R6
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R5
       43 CAPTURE                          VAL R4
       44 CAPTURE                          VAL R2
       45 DUPTABLE                         R8 K21 [{"Component", "withoutAddedNewline"}]
       46 SETTABLEKS                       R7 R8 K19 ["Component"]
       48 SETTABLEKS                       R5 R8 K20 ["withoutAddedNewline"]
       50 RETURN                           R8 1
