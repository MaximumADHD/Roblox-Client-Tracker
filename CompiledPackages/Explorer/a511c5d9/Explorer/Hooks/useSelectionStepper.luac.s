PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["getIndexOfInstanceId"]
        3 MOVE                             R3 R1
        4 CALL                             R2 1 1
        5 JUMPIFEQKNIL                     R2 ; [+28]
        7 GETUPVAL                         R4 1
        8 GETUPVAL                         R7 1
        9 GETTABLEKS                       R8 R0 K1 ["furthestSelectedVisibleIndex"]
       11 MUL                              R6 R7 R8
       12 GETUPVAL                         R8 1
       13 MUL                              R7 R8 R2
       14 FASTCALL2                        MATH_MIN R6 R7 ; [+3]
       16 GETIMPORT                        R5 K4 [math.min]
       18 CALL                             R5 2 1
       19 MUL                              R3 R4 R5
       20 SETTABLEKS                       R3 R0 K1 ["furthestSelectedVisibleIndex"]
       22 GETTABLEKS                       R3 R0 K5 ["selectedVisibleIds"]
       24 LOADB                            R4 1
       25 SETTABLE                         R4 R3 R1
       26 GETTABLEKS                       R4 R0 K6 ["selectedVisibleIdsArray"]
       28 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
       30 MOVE                             R5 R1
       31 GETIMPORT                        R3 K9 [table.insert]
       33 CALL                             R3 2 0
       34 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getNthDescendant"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["children"]
        6 MOVE                             R3 R0
        7 CALL                             R1 2 1
        8 JUMPIFNOTEQKNIL                  R1 ; [+2]
       10 LOADB                            R3 0 +1
       11 LOADB                            R3 1
       12 FASTCALL2K                       ASSERT R3 K2 ; [+4]
       14 LOADK                            R4 K2 ["Selected node not found in search root"]
       15 GETIMPORT                        R2 K4 [assert]
       17 CALL                             R2 2 0
       18 GETTABLEKS                       R2 R1 K5 ["datum"]
       20 GETTABLEKS                       R2 R2 K6 ["id"]
       22 GETUPVAL                         R4 2
       23 GETTABLEKS                       R4 R4 K7 ["selectedVisibleIds"]
       25 GETTABLE                         R3 R4 R2
       26 JUMPIF                           R3 ; [+15]
       27 GETUPVAL                         R3 3
       28 JUMPIFEQKNIL                     R3 ; [+5]
       30 GETUPVAL                         R3 3
       31 MOVE                             R4 R2
       32 CALL                             R3 1 1
       33 JUMPIFNOT                        R3 ; [+8]
       34 GETUPVAL                         R3 4
       35 CALL                             R3 0 1
       36 JUMPIFNOT                        R3 ; [+7]
       37 GETTABLEKS                       R3 R1 K5 ["datum"]
       39 GETTABLEKS                       R3 R3 K8 ["isGhost"]
       41 JUMPIFNOT                        R3 ; [+2]
       42 LOADB                            R3 0
       43 RETURN                           R3 1
       44 GETUPVAL                         R3 5
       45 JUMPIFNOT                        R3 ; [+20]
       46 GETUPVAL                         R4 2
       47 GETTABLEKS                       R4 R4 K9 ["selectedVisibleIdsArray"]
       49 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       51 MOVE                             R5 R2
       52 GETIMPORT                        R3 K12 [table.insert]
       54 CALL                             R3 2 0
       55 GETUPVAL                         R3 6
       56 GETTABLEKS                       R3 R3 K13 ["selectIds"]
       58 GETIMPORT                        R4 K15 [table.freeze]
       60 GETUPVAL                         R5 2
       61 GETTABLEKS                       R5 R5 K9 ["selectedVisibleIdsArray"]
       63 CALL                             R4 1 -1
       64 CALL                             R3 -1 0
       65 JUMP                             ; [+12]
       66 GETUPVAL                         R3 6
       67 GETTABLEKS                       R3 R3 K13 ["selectIds"]
       69 GETIMPORT                        R4 K15 [table.freeze]
       71 NEWTABLE                         R5 0 1
       73 MOVE                             R6 R2
       74 SETLIST                          R5 R6 1 [1]
       76 CALL                             R4 1 -1
       77 CALL                             R3 -1 0
       78 LOADB                            R3 1
       79 RETURN                           R3 1

PROTO_2:
        0 JUMPIFNOTEQKN                    R0 K0 [0] ; [+2]
        2 RETURN                           R0 0
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K1 ["focusedRootObservable"]
        6 GETTABLEKS                       R3 R3 K2 ["get"]
        8 CALL                             R3 0 1
        9 JUMPIFNOTEQKNIL                  R3 ; [+2]
       11 LOADB                            R5 0 +1
       12 LOADB                            R5 1
       13 FASTCALL2K                       ASSERT R5 K3 ; [+4]
       15 LOADK                            R6 K3 ["No root when selecting next search node"]
       16 GETIMPORT                        R4 K5 [assert]
       18 CALL                             R4 2 0
       19 GETUPVAL                         R4 1
       20 GETUPVAL                         R5 0
       21 CALL                             R4 1 1
       22 JUMPIFNOTEQKN                    R4 K0 [0] ; [+2]
       24 RETURN                           R0 0
       25 FASTCALL1                        MATH_SIGN R0 ; [+3]
       26 MOVE                             R6 R0
       27 GETIMPORT                        R5 K8 [math.sign]
       29 CALL                             R5 1 1
       30 DUPTABLE                         R6 K12 [{"furthestSelectedVisibleIndex", "selectedVisibleIds", "selectedVisibleIdsArray"}]
       31 MUL                              R8 R5 R4
       32 ADDK                             R7 R8 K13 [1]
       33 SETTABLEKS                       R7 R6 K9 ["furthestSelectedVisibleIndex"]
       35 NEWTABLE                         R7 0 0
       37 SETTABLEKS                       R7 R6 K10 ["selectedVisibleIds"]
       39 NEWTABLE                         R7 0 0
       41 SETTABLEKS                       R7 R6 K11 ["selectedVisibleIdsArray"]
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K14 ["selectedIdsArrayObservable"]
       46 GETTABLEKS                       R7 R7 K2 ["get"]
       48 CALL                             R7 0 1
       49 GETUPVAL                         R8 2
       50 MOVE                             R9 R7
       51 NEWCLOSURE                       R10 P0
       52 CAPTURE                          UPVAL U0
       53 CAPTURE                          VAL R5
       54 MOVE                             R11 R6
       55 CALL                             R8 3 1
       56 NEWCLOSURE                       R9 P1
       57 CAPTURE                          UPVAL U3
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R8
       60 CAPTURE                          VAL R2
       61 CAPTURE                          UPVAL U4
       62 CAPTURE                          VAL R1
       63 CAPTURE                          UPVAL U0
       64 GETTABLEKS                       R12 R8 K11 ["selectedVisibleIdsArray"]
       66 LENGTH                           R11 R12
       67 JUMPIFNOTEQKN                    R11 K0 [0] ; [+8]
       69 LOADN                            R11 0
       70 JUMPIFNOTLT                      R5 R11 ; [+3]
       72 MOVE                             R10 R4
       73 JUMP                             ; [+12]
       74 LOADN                            R10 1
       75 JUMP                             ; [+10]
       76 GETTABLEKS                       R12 R8 K9 ["furthestSelectedVisibleIndex"]
       78 ADD                              R11 R12 R0
       79 LOADN                            R12 1
       80 FASTCALL3                        MATH_CLAMP R11 R12 R4
       82 MOVE                             R13 R4
       83 GETIMPORT                        R10 K16 [math.clamp]
       85 CALL                             R10 3 1
       86 LOADN                            R12 0
       87 JUMPIFNOTLT                      R5 R12 ; [+3]
       89 LOADN                            R11 1
       90 JUMP                             ; [+1]
       91 MOVE                             R11 R4
       92 MOVE                             R14 R10
       93 MOVE                             R12 R11
       94 MOVE                             R13 R5
       95 FORNPREP                         R12
       96 MOVE                             R15 R9
       97 MOVE                             R16 R14
       98 CALL                             R15 1 1
       99 JUMPIFNOT                        R15 ; [+1]
      100 RETURN                           R0 0
      101 FORNLOOP                         R12
      102 MOVE                             R14 R10
      103 GETTABLEKS                       R12 R8 K9 ["furthestSelectedVisibleIndex"]
      105 MINUS                            R13 R5
      106 FORNPREP                         R12
      107 MOVE                             R15 R9
      108 MOVE                             R16 R14
      109 CALL                             R15 1 1
      110 JUMPIFNOT                        R15 ; [+1]
      111 RETURN                           R0 0
      112 FORNLOOP                         R12
      113 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 NEWTABLE                         R3 0 1
       11 MOVE                             R4 R0
       12 SETLIST                          R3 R4 1 [1]
       14 CALL                             R1 2 1
       15 DUPTABLE                         R2 K2 [{"stepSelectedNode"}]
       16 SETTABLEKS                       R1 R2 K1 ["stepSelectedNode"]
       18 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Explorer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["ExplorerNodeChildrenMutable"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["RpcTypes"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["Flags"]
       30 GETTABLEKS                       R5 R5 K12 ["getFFlagExplorerSkipGhosts"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETTABLEKS                       R6 R0 K6 ["Util"]
       37 GETTABLEKS                       R6 R6 K13 ["getItemCount"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETTABLEKS                       R7 R0 K6 ["Util"]
       44 GETTABLEKS                       R7 R7 K14 ["reduceList"]
       46 CALL                             R6 1 1
       47 DUPCLOSURE                       R7 K15 [PROTO_3]
       48 CAPTURE                          VAL R2
       49 CAPTURE                          VAL R5
       50 CAPTURE                          VAL R6
       51 CAPTURE                          VAL R1
       52 CAPTURE                          VAL R4
       53 RETURN                           R7 1
