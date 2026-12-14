PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onToggle"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["id"]
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R1 K1 [{"AddButton"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["createElement"]
        4 GETUPVAL                         R3 1
        5 DUPTABLE                         R4 K11 [{["text"] = "Add item", ["onActivated"], ["variant"], ["LayoutOrder"] = 0, ["testId"] = "--todo-list-example-add"}]
        6 GETTABLEKS                       R5 R0 K12 ["onAdd"]
        8 SETTABLEKS                       R5 R4 K5 ["onActivated"]
       10 GETUPVAL                         R5 2
       11 GETTABLEKS                       R5 R5 K13 ["Standard"]
       13 SETTABLEKS                       R5 R4 K6 ["variant"]
       15 CALL                             R2 2 1
       16 SETTABLEKS                       R2 R1 K0 ["AddButton"]
       18 GETTABLEKS                       R2 R0 K14 ["items"]
       20 LOADNIL                          R3
       21 LOADNIL                          R4
       22 FORGPREP                         R2
       23 LOADK                            R7 K15 ["Item%*"]
       24 GETTABLEKS                       R9 R6 K16 ["id"]
       26 NAMECALL                         R7 R7 K17 ["format"]
       28 CALL                             R7 2 1
       29 GETUPVAL                         R8 0
       30 GETTABLEKS                       R8 R8 K2 ["createElement"]
       32 GETUPVAL                         R9 3
       33 DUPTABLE                         R10 K20 [{"label", "isChecked", "onActivated", "LayoutOrder", "testId"}]
       34 GETTABLEKS                       R11 R6 K3 ["text"]
       36 SETTABLEKS                       R11 R10 K18 ["label"]
       38 GETTABLEKS                       R11 R6 K21 ["isDone"]
       40 SETTABLEKS                       R11 R10 K19 ["isChecked"]
       42 NEWCLOSURE                       R11 P0
       43 CAPTURE                          VAL R0
       44 CAPTURE                          VAL R6
       45 SETTABLEKS                       R11 R10 K5 ["onActivated"]
       47 SETTABLEKS                       R5 R10 K7 ["LayoutOrder"]
       49 LOADK                            R11 K22 ["--todo-list-example-item-%*"]
       50 GETTABLEKS                       R13 R6 K16 ["id"]
       52 NAMECALL                         R11 R11 K17 ["format"]
       54 CALL                             R11 2 1
       55 SETTABLEKS                       R11 R10 K9 ["testId"]
       57 CALL                             R8 2 1
       58 SETTABLE                         R8 R1 R7
       59 FORGLOOP                         R2 2 ; [-37]
       61 GETUPVAL                         R2 0
       62 GETTABLEKS                       R2 R2 K2 ["createElement"]
       64 GETUPVAL                         R3 4
       65 DUPTABLE                         R4 K25 [{["tag"] = "col gap-small auto-xy"}]
       66 MOVE                             R5 R1
       67 CALL                             R2 3 -1
       68 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SuperTemplate"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["View"]
       23 GETTABLEKS                       R4 R2 K10 ["Button"]
       25 GETTABLEKS                       R5 R2 K11 ["Checkbox"]
       27 GETTABLEKS                       R6 R2 K12 ["Enums"]
       29 GETTABLEKS                       R6 R6 K13 ["ButtonVariant"]
       31 DUPCLOSURE                       R7 K14 [PROTO_1]
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R4
       34 CAPTURE                          VAL R6
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R3
       37 RETURN                           R7 1
