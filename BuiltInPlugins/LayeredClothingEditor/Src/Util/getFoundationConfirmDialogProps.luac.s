PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["OnConfirm"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R6 0
        1 GETTABLE                         R5 R6 R1
        2 JUMPIFNOTEQKNIL                  R5 ; [+2]
        4 LOADB                            R7 0 +1
        5 LOADB                            R7 1
        6 FASTCALL2K                       ASSERT R7 K0 ; [+4]
        8 LOADK                            R8 K0 ["ShowDialog only supports AvatarToolsShared's ConfirmDialog and ConfirmCancelDialog"]
        9 GETIMPORT                        R6 K2 [assert]
       11 CALL                             R6 2 0
       12 JUMPIFNOT                        R5 ; [+3]
       13 GETTABLEKS                       R6 R2 K3 ["Link"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R6
       17 DUPTABLE                         R7 K13 [{"uri", "windowTitle", "description", "confirmText", "cancelText", "onConfirm", "onCancel", "onClose", "link"}]
       18 SETTABLEKS                       R3 R7 K4 ["uri"]
       20 GETTABLEKS                       R8 R2 K14 ["Title"]
       22 JUMPIF                           R8 ; [+5]
       23 LOADK                            R10 K15 ["Dialog"]
       24 LOADK                            R11 K16 ["DefaultTitle"]
       25 NAMECALL                         R8 R0 K17 ["getText"]
       27 CALL                             R8 3 1
       28 SETTABLEKS                       R8 R7 K5 ["windowTitle"]
       30 GETTABLEKS                       R8 R2 K18 ["Text"]
       32 SETTABLEKS                       R8 R7 K6 ["description"]
       34 GETTABLEKS                       R8 R2 K19 ["ConfirmText"]
       36 JUMPIF                           R8 ; [+5]
       37 LOADK                            R10 K15 ["Dialog"]
       38 LOADK                            R11 K20 ["Confirm"]
       39 NAMECALL                         R8 R0 K17 ["getText"]
       41 CALL                             R8 3 1
       42 SETTABLEKS                       R8 R7 K7 ["confirmText"]
       44 JUMPIFNOT                        R5 ; [+9]
       45 GETTABLEKS                       R8 R2 K21 ["CancelText"]
       47 JUMPIF                           R8 ; [+7]
       48 LOADK                            R10 K15 ["Dialog"]
       49 LOADK                            R11 K22 ["Cancel"]
       50 NAMECALL                         R8 R0 K17 ["getText"]
       52 CALL                             R8 3 1
       53 JUMP                             ; [+1]
       54 LOADNIL                          R8
       55 SETTABLEKS                       R8 R7 K8 ["cancelText"]
       57 JUMPIFNOT                        R5 ; [+4]
       58 NEWCLOSURE                       R8 P0
       59 CAPTURE                          VAL R4
       60 CAPTURE                          VAL R2
       61 JUMP                             ; [+1]
       62 MOVE                             R8 R4
       63 SETTABLEKS                       R8 R7 K9 ["onConfirm"]
       65 SETTABLEKS                       R4 R7 K10 ["onCancel"]
       67 SETTABLEKS                       R4 R7 K11 ["onClose"]
       69 JUMPIFNOT                        R6 ; [+10]
       70 DUPTABLE                         R8 K25 [{"text", "url"}]
       71 GETTABLEKS                       R9 R6 K18 ["Text"]
       73 SETTABLEKS                       R9 R8 K23 ["text"]
       75 GETTABLEKS                       R9 R6 K26 ["Url"]
       77 SETTABLEKS                       R9 R8 K24 ["url"]
       79 JUMP                             ; [+1]
       80 LOADNIL                          R8
       81 SETTABLEKS                       R8 R7 K12 ["link"]
       83 RETURN                           R7 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["AvatarToolsShared"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K7 ["Components"]
       18 NEWTABLE                         R3 2 0
       20 GETTABLEKS                       R4 R2 K8 ["ConfirmDialog"]
       22 LOADB                            R5 0
       23 SETTABLE                         R5 R3 R4
       24 GETTABLEKS                       R4 R2 K9 ["ConfirmCancelDialog"]
       26 LOADB                            R5 1
       27 SETTABLE                         R5 R3 R4
       28 DUPCLOSURE                       R4 K10 [PROTO_1]
       29 CAPTURE                          VAL R3
       30 RETURN                           R4 1
