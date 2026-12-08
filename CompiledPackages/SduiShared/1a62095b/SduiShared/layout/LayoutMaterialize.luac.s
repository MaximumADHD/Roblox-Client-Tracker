PROTO_0:
        0 GETTABLEKS                       R4 R0 K0 ["id"]
        2 GETTABLE                         R3 R1 R4
        3 JUMPIFNOTEQKNIL                  R3 ; [+2]
        5 RETURN                           R0 1
        6 MOVE                             R4 R3
        7 LOADNIL                          R5
        8 LOADNIL                          R6
        9 FORGPREP                         R4
       10 JUMPIFNOTEQKS                    R7 K1 ["field"] ; [+13]
       12 GETUPVAL                         R9 0
       13 GETTABLEKS                       R9 R9 K2 ["localize"]
       15 MOVE                             R10 R8
       16 MOVE                             R11 R2
       17 LOADNIL                          R12
       18 CALL                             R9 3 3
       19 FORGPREP                         R9
       20 SETTABLE                         R13 R0 R12
       21 FORGLOOP                         R9 2 ; [-2]
       23 JUMP                             ; [+8]
       24 GETUPVAL                         R9 0
       25 GETTABLEKS                       R9 R9 K2 ["localize"]
       27 MOVE                             R10 R8
       28 MOVE                             R11 R2
       29 LOADNIL                          R12
       30 CALL                             R9 3 1
       31 SETTABLE                         R9 R0 R7
       32 FORGLOOP                         R4 2 ; [-23]
       34 RETURN                           R0 1

PROTO_1:
        0 LOADNIL                          R1
        1 MOVE                             R2 R0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETUPVAL                         R8 0
        6 GETTABLE                         R7 R8 R5
        7 JUMPIF                           R7 ; [+20]
        8 FASTCALL1                        TYPE R6 ; [+3]
        9 MOVE                             R8 R6
       10 GETIMPORT                        R7 K1 [type]
       12 CALL                             R7 1 1
       13 JUMPIFEQKS                       R7 K2 ["string"] ; [+8]
       15 FASTCALL1                        TYPE R6 ; [+3]
       16 MOVE                             R8 R6
       17 GETIMPORT                        R7 K1 [type]
       19 CALL                             R7 1 1
       20 JUMPIFNOTEQKS                    R7 K3 ["number"] ; [+7]
       22 MOVE                             R7 R1
       23 JUMPIF                           R7 ; [+2]
       24 NEWTABLE                         R7 0 0
       26 MOVE                             R1 R7
       27 SETTABLE                         R6 R1 R5
       28 FORGLOOP                         R2 2 ; [-24]
       30 RETURN                           R1 1

PROTO_2:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFEQKS                       R3 K2 ["table"] ; [+2]
        7 RETURN                           R0 1
        8 LENGTH                           R3 R0
        9 LOADN                            R4 0
       10 JUMPIFNOTLT                      R4 R3 ; [+27]
       12 NEWTABLE                         R3 0 0
       14 MOVE                             R4 R0
       15 LOADNIL                          R5
       16 LOADNIL                          R6
       17 FORGPREP                         R4
       18 MOVE                             R10 R3
       19 MOVE                             R11 R2
       20 MOVE                             R12 R8
       21 MOVE                             R13 R1
       22 JUMPIF                           R13 ; [+2]
       23 GETTABLEKS                       R13 R8 K3 ["args"]
       25 CALL                             R11 2 -1
       26 FASTCALL                         TABLE_INSERT ; [+2]
       27 GETIMPORT                        R9 K5 [table.insert]
       29 CALL                             R9 -1 0
       30 FORGLOOP                         R4 2 ; [-13]
       32 GETIMPORT                        R4 K7 [table.concat]
       34 MOVE                             R5 R3
       35 LOADK                            R6 K8 [""]
       36 CALL                             R4 2 -1
       37 RETURN                           R4 -1
       38 GETTABLEKS                       R4 R0 K9 ["textParts"]
       40 FASTCALL1                        TYPE R4 ; [+2]
       41 GETIMPORT                        R3 K1 [type]
       43 CALL                             R3 1 1
       44 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+12]
       46 GETUPVAL                         R3 0
       47 GETTABLEKS                       R3 R3 K10 ["localize"]
       49 MOVE                             R4 R0
       50 MOVE                             R5 R2
       51 MOVE                             R6 R1
       52 JUMPIF                           R6 ; [+2]
       53 GETTABLEKS                       R6 R0 K3 ["args"]
       55 CALL                             R3 3 -1
       56 RETURN                           R3 -1
       57 MOVE                             R3 R2
       58 MOVE                             R4 R0
       59 MOVE                             R5 R1
       60 JUMPIF                           R5 ; [+2]
       61 GETTABLEKS                       R5 R0 K3 ["args"]
       63 CALL                             R3 2 -1
       64 RETURN                           R3 -1

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 GETTABLEKS                       R3 R0 K0 ["children"]
        4 JUMPIF                           R3 ; [+2]
        5 NEWTABLE                         R3 0 0
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETUPVAL                         R8 0
       11 MOVE                             R9 R7
       12 MOVE                             R10 R1
       13 CALL                             R8 2 1
       14 JUMPIFEQKNIL                     R8 ; [+8]
       16 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       18 MOVE                             R10 R2
       19 MOVE                             R11 R8
       20 GETIMPORT                        R9 K3 [table.insert]
       22 CALL                             R9 2 0
       23 FORGLOOP                         R3 2 ; [-14]
       25 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K15 [{[1], ["type"] = "tabs", ["variant"], ["backText"], ["continueText"], ["saveText"], ["cancelText"], ["guidance"], ["guidanceTabId"], ["guidanceTitle"], ["guidanceButtonText"], ["guidanceCloseText"], ["when"], ["children"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["variant"]
        8 SETTABLEKS                       R4 R3 K3 ["variant"]
       10 GETTABLEKS                       R4 R0 K4 ["backText"]
       12 SETTABLEKS                       R4 R3 K4 ["backText"]
       14 GETTABLEKS                       R4 R0 K5 ["continueText"]
       16 SETTABLEKS                       R4 R3 K5 ["continueText"]
       18 GETTABLEKS                       R4 R0 K6 ["saveText"]
       20 SETTABLEKS                       R4 R3 K6 ["saveText"]
       22 GETTABLEKS                       R4 R0 K7 ["cancelText"]
       24 SETTABLEKS                       R4 R3 K7 ["cancelText"]
       26 GETTABLEKS                       R4 R0 K8 ["guidance"]
       28 SETTABLEKS                       R4 R3 K8 ["guidance"]
       30 GETTABLEKS                       R4 R0 K9 ["guidanceTabId"]
       32 SETTABLEKS                       R4 R3 K9 ["guidanceTabId"]
       34 GETTABLEKS                       R4 R0 K10 ["guidanceTitle"]
       36 SETTABLEKS                       R4 R3 K10 ["guidanceTitle"]
       38 GETTABLEKS                       R4 R0 K11 ["guidanceButtonText"]
       40 SETTABLEKS                       R4 R3 K11 ["guidanceButtonText"]
       42 GETTABLEKS                       R4 R0 K12 ["guidanceCloseText"]
       44 SETTABLEKS                       R4 R3 K12 ["guidanceCloseText"]
       46 GETTABLEKS                       R4 R0 K13 ["when"]
       48 SETTABLEKS                       R4 R3 K13 ["when"]
       50 GETUPVAL                         R4 1
       51 MOVE                             R5 R0
       52 MOVE                             R6 R1
       53 CALL                             R4 2 1
       54 SETTABLEKS                       R4 R3 K14 ["children"]
       56 GETTABLEKS                       R4 R1 K16 ["labels"]
       58 GETTABLEKS                       R5 R1 K17 ["translate"]
       60 CALL                             R2 3 1
       61 RETURN                           R2 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K8 [{[1], ["type"] = "tab", ["title"], ["complete"], ["canContinue"], ["when"], ["children"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["title"]
        8 SETTABLEKS                       R4 R3 K3 ["title"]
       10 GETTABLEKS                       R4 R0 K4 ["complete"]
       12 SETTABLEKS                       R4 R3 K4 ["complete"]
       14 GETTABLEKS                       R4 R0 K5 ["canContinue"]
       16 SETTABLEKS                       R4 R3 K5 ["canContinue"]
       18 GETTABLEKS                       R4 R0 K6 ["when"]
       20 SETTABLEKS                       R4 R3 K6 ["when"]
       22 GETUPVAL                         R4 1
       23 MOVE                             R5 R0
       24 MOVE                             R6 R1
       25 CALL                             R4 2 1
       26 SETTABLEKS                       R4 R3 K7 ["children"]
       28 GETTABLEKS                       R4 R1 K9 ["labels"]
       30 GETTABLEKS                       R5 R1 K10 ["translate"]
       32 CALL                             R2 3 1
       33 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K28 [{[1], ["type"] = "section", ["title"], ["titleTag"], ["webTitleTag"], ["webDescriptionTag"], ["description"], ["descriptionSize"], ["descriptionTypography"], ["descriptionLinks"], ["descriptionTextTag"], ["descriptionLinkColor"], ["descriptionLinkUnderline"], ["textFormat"], ["variant"], ["size"], ["placement"], ["complete"], ["status"], ["statusText"], ["initiallyOpen"], ["tag"], ["maxWidth"], ["action"], ["href"], ["when"], ["children"]}]
        2 GETTABLEKS                       R5 R0 K0 ["id"]
        4 ORK                              R4 R5 K29 ["Group"]
        5 SETTABLEKS                       R4 R3 K0 ["id"]
        7 GETTABLEKS                       R4 R0 K3 ["title"]
        9 SETTABLEKS                       R4 R3 K3 ["title"]
       11 GETTABLEKS                       R4 R0 K4 ["titleTag"]
       13 SETTABLEKS                       R4 R3 K4 ["titleTag"]
       15 GETTABLEKS                       R4 R0 K5 ["webTitleTag"]
       17 SETTABLEKS                       R4 R3 K5 ["webTitleTag"]
       19 GETTABLEKS                       R4 R0 K6 ["webDescriptionTag"]
       21 SETTABLEKS                       R4 R3 K6 ["webDescriptionTag"]
       23 GETTABLEKS                       R4 R0 K7 ["description"]
       25 SETTABLEKS                       R4 R3 K7 ["description"]
       27 GETTABLEKS                       R4 R0 K8 ["descriptionSize"]
       29 SETTABLEKS                       R4 R3 K8 ["descriptionSize"]
       31 GETTABLEKS                       R4 R0 K9 ["descriptionTypography"]
       33 SETTABLEKS                       R4 R3 K9 ["descriptionTypography"]
       35 GETTABLEKS                       R4 R0 K10 ["descriptionLinks"]
       37 SETTABLEKS                       R4 R3 K10 ["descriptionLinks"]
       39 GETTABLEKS                       R4 R0 K11 ["descriptionTextTag"]
       41 SETTABLEKS                       R4 R3 K11 ["descriptionTextTag"]
       43 GETTABLEKS                       R4 R0 K12 ["descriptionLinkColor"]
       45 SETTABLEKS                       R4 R3 K12 ["descriptionLinkColor"]
       47 GETTABLEKS                       R4 R0 K13 ["descriptionLinkUnderline"]
       49 SETTABLEKS                       R4 R3 K13 ["descriptionLinkUnderline"]
       51 GETTABLEKS                       R4 R0 K14 ["textFormat"]
       53 SETTABLEKS                       R4 R3 K14 ["textFormat"]
       55 GETTABLEKS                       R4 R0 K15 ["variant"]
       57 SETTABLEKS                       R4 R3 K15 ["variant"]
       59 GETTABLEKS                       R4 R0 K16 ["size"]
       61 SETTABLEKS                       R4 R3 K16 ["size"]
       63 GETTABLEKS                       R4 R0 K17 ["placement"]
       65 SETTABLEKS                       R4 R3 K17 ["placement"]
       67 GETTABLEKS                       R4 R0 K18 ["complete"]
       69 SETTABLEKS                       R4 R3 K18 ["complete"]
       71 GETTABLEKS                       R4 R0 K19 ["status"]
       73 SETTABLEKS                       R4 R3 K19 ["status"]
       75 GETTABLEKS                       R4 R0 K20 ["statusText"]
       77 SETTABLEKS                       R4 R3 K20 ["statusText"]
       79 GETTABLEKS                       R4 R0 K21 ["initiallyOpen"]
       81 SETTABLEKS                       R4 R3 K21 ["initiallyOpen"]
       83 GETTABLEKS                       R4 R0 K22 ["tag"]
       85 SETTABLEKS                       R4 R3 K22 ["tag"]
       87 GETTABLEKS                       R4 R0 K23 ["maxWidth"]
       89 SETTABLEKS                       R4 R3 K23 ["maxWidth"]
       91 GETTABLEKS                       R4 R0 K24 ["action"]
       93 SETTABLEKS                       R4 R3 K24 ["action"]
       95 GETTABLEKS                       R4 R0 K25 ["href"]
       97 SETTABLEKS                       R4 R3 K25 ["href"]
       99 GETTABLEKS                       R4 R0 K26 ["when"]
      101 SETTABLEKS                       R4 R3 K26 ["when"]
      103 GETUPVAL                         R4 1
      104 MOVE                             R5 R0
      105 MOVE                             R6 R1
      106 CALL                             R4 2 1
      107 SETTABLEKS                       R4 R3 K27 ["children"]
      109 GETTABLEKS                       R4 R1 K30 ["labels"]
      111 GETTABLEKS                       R5 R1 K31 ["translate"]
      113 CALL                             R2 3 1
      114 RETURN                           R2 1

PROTO_7:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K7 [{[1], ["type"] = "table", ["columns"], ["rows"], ["action"], ["when"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["columns"]
        8 SETTABLEKS                       R4 R3 K3 ["columns"]
       10 GETTABLEKS                       R4 R0 K4 ["rows"]
       12 SETTABLEKS                       R4 R3 K4 ["rows"]
       14 GETTABLEKS                       R4 R0 K5 ["action"]
       16 SETTABLEKS                       R4 R3 K5 ["action"]
       18 GETTABLEKS                       R4 R0 K6 ["when"]
       20 SETTABLEKS                       R4 R3 K6 ["when"]
       22 GETTABLEKS                       R4 R1 K8 ["labels"]
       24 GETTABLEKS                       R5 R1 K9 ["translate"]
       26 CALL                             R2 3 1
       27 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K14 [{[1], ["type"] = "textbox", ["label"], ["labelTag"], ["disabledLabelTag"], ["inputVariant"], ["size"], ["webSize"], ["value"], ["when"], ["isEditable"], ["required"], ["max"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["label"]
        8 SETTABLEKS                       R4 R3 K3 ["label"]
       10 GETTABLEKS                       R4 R0 K4 ["labelTag"]
       12 SETTABLEKS                       R4 R3 K4 ["labelTag"]
       14 GETTABLEKS                       R4 R0 K5 ["disabledLabelTag"]
       16 SETTABLEKS                       R4 R3 K5 ["disabledLabelTag"]
       18 GETTABLEKS                       R4 R0 K6 ["inputVariant"]
       20 SETTABLEKS                       R4 R3 K6 ["inputVariant"]
       22 GETTABLEKS                       R4 R0 K7 ["size"]
       24 SETTABLEKS                       R4 R3 K7 ["size"]
       26 GETTABLEKS                       R4 R0 K8 ["webSize"]
       28 SETTABLEKS                       R4 R3 K8 ["webSize"]
       30 GETTABLEKS                       R4 R0 K9 ["value"]
       32 SETTABLEKS                       R4 R3 K9 ["value"]
       34 GETTABLEKS                       R4 R0 K10 ["when"]
       36 SETTABLEKS                       R4 R3 K10 ["when"]
       38 GETTABLEKS                       R4 R0 K15 ["editable"]
       40 SETTABLEKS                       R4 R3 K11 ["isEditable"]
       42 GETTABLEKS                       R4 R0 K12 ["required"]
       44 SETTABLEKS                       R4 R3 K12 ["required"]
       46 GETTABLEKS                       R4 R0 K13 ["max"]
       48 SETTABLEKS                       R4 R3 K13 ["max"]
       50 GETTABLEKS                       R4 R1 K16 ["labels"]
       52 GETTABLEKS                       R5 R1 K17 ["translate"]
       54 CALL                             R2 3 1
       55 RETURN                           R2 1

PROTO_9:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K14 [{[1], ["type"] = "textarea", ["label"], ["labelTag"], ["disabledLabelTag"], ["inputVariant"], ["size"], ["webSize"], ["value"], ["when"], ["isEditable"], ["required"], ["max"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["label"]
        8 SETTABLEKS                       R4 R3 K3 ["label"]
       10 GETTABLEKS                       R4 R0 K4 ["labelTag"]
       12 SETTABLEKS                       R4 R3 K4 ["labelTag"]
       14 GETTABLEKS                       R4 R0 K5 ["disabledLabelTag"]
       16 SETTABLEKS                       R4 R3 K5 ["disabledLabelTag"]
       18 GETTABLEKS                       R4 R0 K6 ["inputVariant"]
       20 SETTABLEKS                       R4 R3 K6 ["inputVariant"]
       22 GETTABLEKS                       R4 R0 K7 ["size"]
       24 SETTABLEKS                       R4 R3 K7 ["size"]
       26 GETTABLEKS                       R4 R0 K8 ["webSize"]
       28 SETTABLEKS                       R4 R3 K8 ["webSize"]
       30 GETTABLEKS                       R4 R0 K9 ["value"]
       32 SETTABLEKS                       R4 R3 K9 ["value"]
       34 GETTABLEKS                       R4 R0 K10 ["when"]
       36 SETTABLEKS                       R4 R3 K10 ["when"]
       38 GETTABLEKS                       R4 R0 K15 ["editable"]
       40 SETTABLEKS                       R4 R3 K11 ["isEditable"]
       42 GETTABLEKS                       R4 R0 K12 ["required"]
       44 SETTABLEKS                       R4 R3 K12 ["required"]
       46 GETTABLEKS                       R4 R0 K13 ["max"]
       48 SETTABLEKS                       R4 R3 K13 ["max"]
       50 GETTABLEKS                       R4 R1 K16 ["labels"]
       52 GETTABLEKS                       R5 R1 K17 ["translate"]
       54 CALL                             R2 3 1
       55 RETURN                           R2 1

PROTO_10:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K8 [{[1], ["type"] = "segmented", ["titleTag"], ["value"], ["when"], ["isEditable"], ["options"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["titleTag"]
        8 SETTABLEKS                       R4 R3 K3 ["titleTag"]
       10 GETTABLEKS                       R4 R0 K4 ["value"]
       12 SETTABLEKS                       R4 R3 K4 ["value"]
       14 GETTABLEKS                       R4 R0 K5 ["when"]
       16 SETTABLEKS                       R4 R3 K5 ["when"]
       18 GETTABLEKS                       R4 R0 K9 ["editable"]
       20 SETTABLEKS                       R4 R3 K6 ["isEditable"]
       22 GETTABLEKS                       R4 R0 K7 ["options"]
       24 SETTABLEKS                       R4 R3 K7 ["options"]
       26 GETTABLEKS                       R4 R1 K10 ["labels"]
       28 GETTABLEKS                       R5 R1 K11 ["translate"]
       30 CALL                             R2 3 1
       31 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K17 [{[1], ["type"] = "media", ["labelTag"], ["labelPosition"], ["variant"], ["image"], ["thumbnailId"], ["thumbnailType"], ["shape"], ["size"], ["tileWidth"], ["tileHeight"], ["displayOnly"], ["action"], ["when"], ["isEditable"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["labelTag"]
        8 SETTABLEKS                       R4 R3 K3 ["labelTag"]
       10 GETTABLEKS                       R4 R0 K4 ["labelPosition"]
       12 SETTABLEKS                       R4 R3 K4 ["labelPosition"]
       14 GETTABLEKS                       R4 R0 K5 ["variant"]
       16 SETTABLEKS                       R4 R3 K5 ["variant"]
       18 GETTABLEKS                       R4 R0 K6 ["image"]
       20 SETTABLEKS                       R4 R3 K6 ["image"]
       22 GETTABLEKS                       R4 R0 K7 ["thumbnailId"]
       24 SETTABLEKS                       R4 R3 K7 ["thumbnailId"]
       26 GETTABLEKS                       R4 R0 K8 ["thumbnailType"]
       28 SETTABLEKS                       R4 R3 K8 ["thumbnailType"]
       30 GETTABLEKS                       R4 R0 K9 ["shape"]
       32 SETTABLEKS                       R4 R3 K9 ["shape"]
       34 GETTABLEKS                       R4 R0 K10 ["size"]
       36 SETTABLEKS                       R4 R3 K10 ["size"]
       38 GETTABLEKS                       R4 R0 K11 ["tileWidth"]
       40 SETTABLEKS                       R4 R3 K11 ["tileWidth"]
       42 GETTABLEKS                       R4 R0 K12 ["tileHeight"]
       44 SETTABLEKS                       R4 R3 K12 ["tileHeight"]
       46 GETTABLEKS                       R4 R0 K13 ["displayOnly"]
       48 SETTABLEKS                       R4 R3 K13 ["displayOnly"]
       50 GETTABLEKS                       R4 R0 K18 ["invoke"]
       52 SETTABLEKS                       R4 R3 K14 ["action"]
       54 GETTABLEKS                       R4 R0 K15 ["when"]
       56 SETTABLEKS                       R4 R3 K15 ["when"]
       58 GETTABLEKS                       R4 R0 K19 ["editable"]
       60 SETTABLEKS                       R4 R3 K16 ["isEditable"]
       62 GETTABLEKS                       R4 R1 K20 ["labels"]
       64 GETTABLEKS                       R5 R1 K21 ["translate"]
       66 CALL                             R2 3 1
       67 RETURN                           R2 1

PROTO_12:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K8 [{[1], ["type"] = "icon", ["name"], ["size"], ["variant"], ["color"], ["when"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["name"]
        8 SETTABLEKS                       R4 R3 K3 ["name"]
       10 GETTABLEKS                       R4 R0 K4 ["size"]
       12 SETTABLEKS                       R4 R3 K4 ["size"]
       14 GETTABLEKS                       R4 R0 K5 ["variant"]
       16 SETTABLEKS                       R4 R3 K5 ["variant"]
       18 GETTABLEKS                       R4 R0 K6 ["color"]
       20 SETTABLEKS                       R4 R3 K6 ["color"]
       22 GETTABLEKS                       R4 R0 K7 ["when"]
       24 SETTABLEKS                       R4 R3 K7 ["when"]
       26 GETTABLEKS                       R4 R1 K9 ["labels"]
       28 GETTABLEKS                       R5 R1 K10 ["translate"]
       30 CALL                             R2 3 1
       31 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K4 [{[1], ["type"] = "divider", ["when"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["when"]
        8 SETTABLEKS                       R4 R3 K3 ["when"]
       10 GETTABLEKS                       R4 R1 K5 ["labels"]
       12 GETTABLEKS                       R5 R1 K6 ["translate"]
       14 CALL                             R2 3 1
       15 RETURN                           R2 1

PROTO_14:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K6 [{[1], ["type"] = "menu", ["label"], ["when"], ["children"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["label"]
        8 SETTABLEKS                       R4 R3 K3 ["label"]
       10 GETTABLEKS                       R4 R0 K4 ["when"]
       12 SETTABLEKS                       R4 R3 K4 ["when"]
       14 GETUPVAL                         R4 1
       15 MOVE                             R5 R0
       16 MOVE                             R6 R1
       17 CALL                             R4 2 1
       18 SETTABLEKS                       R4 R3 K5 ["children"]
       20 GETTABLEKS                       R4 R1 K7 ["labels"]
       22 GETTABLEKS                       R5 R1 K8 ["translate"]
       24 CALL                             R2 3 1
       25 RETURN                           R2 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K16 [{[1], ["type"] = "entity", ["kind"], ["entityId"], ["name"], ["size"], ["nameTag"], ["avatarSize"], ["actionWidth"], ["subtitle"], ["image"], ["action"], ["actionText"], ["when"], ["isEditable"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K17 ["entityKind"]
        8 SETTABLEKS                       R4 R3 K3 ["kind"]
       10 GETTABLEKS                       R4 R0 K4 ["entityId"]
       12 SETTABLEKS                       R4 R3 K4 ["entityId"]
       14 GETTABLEKS                       R4 R0 K18 ["entityName"]
       16 SETTABLEKS                       R4 R3 K5 ["name"]
       18 GETTABLEKS                       R5 R0 K6 ["size"]
       20 ORK                              R4 R5 K19 ["Medium"]
       21 SETTABLEKS                       R4 R3 K6 ["size"]
       23 GETTABLEKS                       R4 R0 K7 ["nameTag"]
       25 SETTABLEKS                       R4 R3 K7 ["nameTag"]
       27 GETTABLEKS                       R4 R0 K8 ["avatarSize"]
       29 SETTABLEKS                       R4 R3 K8 ["avatarSize"]
       31 GETTABLEKS                       R4 R0 K9 ["actionWidth"]
       33 SETTABLEKS                       R4 R3 K9 ["actionWidth"]
       35 GETTABLEKS                       R4 R0 K10 ["subtitle"]
       37 SETTABLEKS                       R4 R3 K10 ["subtitle"]
       39 GETTABLEKS                       R4 R0 K11 ["image"]
       41 SETTABLEKS                       R4 R3 K11 ["image"]
       43 GETTABLEKS                       R4 R0 K20 ["invoke"]
       45 SETTABLEKS                       R4 R3 K12 ["action"]
       47 GETTABLEKS                       R4 R0 K13 ["actionText"]
       49 SETTABLEKS                       R4 R3 K13 ["actionText"]
       51 GETTABLEKS                       R4 R0 K14 ["when"]
       53 SETTABLEKS                       R4 R3 K14 ["when"]
       55 GETTABLEKS                       R4 R0 K21 ["editable"]
       57 SETTABLEKS                       R4 R3 K15 ["isEditable"]
       59 GETTABLEKS                       R4 R1 K22 ["labels"]
       61 GETTABLEKS                       R5 R1 K23 ["translate"]
       63 CALL                             R2 3 1
       64 RETURN                           R2 1

PROTO_16:
        0 LOADK                            R2 K0 ["radio"]
        1 GETTABLEKS                       R3 R0 K1 ["multiple"]
        3 JUMPIFNOTEQKB                    R3 TRUE ; [+9]
        5 GETTABLEKS                       R3 R0 K2 ["variant"]
        7 JUMPIFNOTEQKS                    R3 K3 ["dropdown"] ; [+3]
        9 LOADK                            R2 K4 ["multiselect"]
       10 JUMP                             ; [+17]
       11 LOADK                            R2 K5 ["checkbox"]
       12 JUMP                             ; [+15]
       13 GETTABLEKS                       R3 R0 K2 ["variant"]
       15 JUMPIFNOTEQKS                    R3 K0 ["radio"] ; [+3]
       17 LOADK                            R2 K0 ["radio"]
       18 JUMP                             ; [+9]
       19 GETTABLEKS                       R3 R0 K2 ["variant"]
       21 JUMPIFEQKS                       R3 K3 ["dropdown"] ; [+5]
       23 GETTABLEKS                       R3 R0 K6 ["options"]
       25 JUMPIFEQKNIL                     R3 ; [+2]
       27 LOADK                            R2 K7 ["select"]
       28 GETUPVAL                         R3 0
       29 MOVE                             R4 R0
       30 MOVE                             R5 R1
       31 CALL                             R3 2 1
       32 DUPTABLE                         R4 K26 [{"id", "type", "label", "labelTag", "disabledLabelTag", "inputVariant", "size", "webSize", "textFormat", "tag", "value", "emptyValue", "when", "isEditable", "disabledOptions", "hiddenOptions", "lockedOptions", "options", "children"}]
       33 GETTABLEKS                       R5 R0 K8 ["id"]
       35 SETTABLEKS                       R5 R4 K8 ["id"]
       37 SETTABLEKS                       R2 R4 K9 ["type"]
       39 GETTABLEKS                       R5 R0 K10 ["label"]
       41 SETTABLEKS                       R5 R4 K10 ["label"]
       43 GETTABLEKS                       R5 R0 K11 ["labelTag"]
       45 SETTABLEKS                       R5 R4 K11 ["labelTag"]
       47 GETTABLEKS                       R5 R0 K12 ["disabledLabelTag"]
       49 SETTABLEKS                       R5 R4 K12 ["disabledLabelTag"]
       51 GETTABLEKS                       R5 R0 K13 ["inputVariant"]
       53 SETTABLEKS                       R5 R4 K13 ["inputVariant"]
       55 GETTABLEKS                       R5 R0 K14 ["size"]
       57 SETTABLEKS                       R5 R4 K14 ["size"]
       59 GETTABLEKS                       R5 R0 K15 ["webSize"]
       61 SETTABLEKS                       R5 R4 K15 ["webSize"]
       63 GETTABLEKS                       R5 R0 K16 ["textFormat"]
       65 SETTABLEKS                       R5 R4 K16 ["textFormat"]
       67 GETTABLEKS                       R5 R0 K17 ["tag"]
       69 SETTABLEKS                       R5 R4 K17 ["tag"]
       71 GETTABLEKS                       R5 R0 K18 ["value"]
       73 SETTABLEKS                       R5 R4 K18 ["value"]
       75 GETTABLEKS                       R5 R0 K19 ["emptyValue"]
       77 SETTABLEKS                       R5 R4 K19 ["emptyValue"]
       79 GETTABLEKS                       R5 R0 K20 ["when"]
       81 SETTABLEKS                       R5 R4 K20 ["when"]
       83 GETTABLEKS                       R5 R0 K27 ["editable"]
       85 SETTABLEKS                       R5 R4 K21 ["isEditable"]
       87 GETTABLEKS                       R5 R0 K28 ["disabled"]
       89 SETTABLEKS                       R5 R4 K22 ["disabledOptions"]
       91 GETTABLEKS                       R5 R0 K29 ["hidden"]
       93 SETTABLEKS                       R5 R4 K23 ["hiddenOptions"]
       95 GETTABLEKS                       R5 R0 K30 ["locked"]
       97 SETTABLEKS                       R5 R4 K24 ["lockedOptions"]
       99 GETTABLEKS                       R5 R0 K6 ["options"]
      101 SETTABLEKS                       R5 R4 K6 ["options"]
      103 LENGTH                           R6 R3
      104 LOADN                            R7 0
      105 JUMPIFNOTLT                      R7 R6 ; [+3]
      107 MOVE                             R5 R3
      108 JUMP                             ; [+1]
      109 LOADNIL                          R5
      110 SETTABLEKS                       R5 R4 K25 ["children"]
      112 GETUPVAL                         R5 1
      113 MOVE                             R6 R4
      114 GETTABLEKS                       R7 R1 K31 ["labels"]
      116 GETTABLEKS                       R8 R1 K32 ["translate"]
      118 CALL                             R5 3 1
      119 RETURN                           R5 1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K6 [{[1], ["type"] = "country", ["value"], ["countries"], ["when"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K3 ["value"]
        8 SETTABLEKS                       R4 R3 K3 ["value"]
       10 GETTABLEKS                       R4 R0 K7 ["options"]
       12 JUMPIF                           R4 ; [+2]
       13 GETTABLEKS                       R4 R0 K4 ["countries"]
       15 SETTABLEKS                       R4 R3 K4 ["countries"]
       17 GETTABLEKS                       R4 R0 K5 ["when"]
       19 SETTABLEKS                       R4 R3 K5 ["when"]
       21 GETTABLEKS                       R4 R1 K8 ["labels"]
       23 GETTABLEKS                       R5 R1 K9 ["translate"]
       25 CALL                             R2 3 1
       26 RETURN                           R2 1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 1
        5 DUPTABLE                         R4 K10 [{[1], ["type"] = "robux", ["value"], ["when"], ["min"], ["max"], ["isEditable"], ["layoutOrder"], ["children"]}]
        6 GETTABLEKS                       R5 R0 K0 ["id"]
        8 SETTABLEKS                       R5 R4 K0 ["id"]
       10 GETTABLEKS                       R5 R0 K3 ["value"]
       12 SETTABLEKS                       R5 R4 K3 ["value"]
       14 GETTABLEKS                       R5 R0 K4 ["when"]
       16 SETTABLEKS                       R5 R4 K4 ["when"]
       18 GETTABLEKS                       R5 R0 K5 ["min"]
       20 SETTABLEKS                       R5 R4 K5 ["min"]
       22 GETTABLEKS                       R5 R0 K6 ["max"]
       24 SETTABLEKS                       R5 R4 K6 ["max"]
       26 GETTABLEKS                       R5 R0 K11 ["editable"]
       28 SETTABLEKS                       R5 R4 K7 ["isEditable"]
       30 GETTABLEKS                       R5 R0 K8 ["layoutOrder"]
       32 SETTABLEKS                       R5 R4 K8 ["layoutOrder"]
       34 LENGTH                           R6 R2
       35 LOADN                            R7 0
       36 JUMPIFNOTLT                      R7 R6 ; [+3]
       38 MOVE                             R5 R2
       39 JUMP                             ; [+1]
       40 LOADNIL                          R5
       41 SETTABLEKS                       R5 R4 K9 ["children"]
       43 GETTABLEKS                       R5 R1 K12 ["labels"]
       45 GETTABLEKS                       R6 R1 K13 ["translate"]
       47 CALL                             R3 3 1
       48 RETURN                           R3 1

PROTO_19:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 CALL                             R2 2 1
        4 GETTABLEKS                       R3 R0 K0 ["value"]
        6 GETTABLEKS                       R4 R0 K1 ["on"]
        8 JUMPIFEQKNIL                     R4 ; [+13]
       10 GETTABLEKS                       R4 R0 K2 ["off"]
       12 JUMPIFEQKNIL                     R4 ; [+9]
       14 GETTABLEKS                       R4 R0 K0 ["value"]
       16 GETTABLEKS                       R5 R0 K1 ["on"]
       18 JUMPIFEQ                         R4 R5 ; [+2]
       20 LOADB                            R3 0 +1
       21 LOADB                            R3 1
       22 GETUPVAL                         R4 1
       23 DUPTABLE                         R5 K12 [{["id"], ["type"] = "switch", ["variant"], ["checkboxLabelTypography"], [5], ["isEditable"], ["set"], ["on"], ["off"], ["when"], ["children"]}]
       24 GETTABLEKS                       R6 R0 K3 ["id"]
       26 SETTABLEKS                       R6 R5 K3 ["id"]
       28 GETTABLEKS                       R6 R0 K6 ["variant"]
       30 SETTABLEKS                       R6 R5 K6 ["variant"]
       32 GETTABLEKS                       R6 R0 K7 ["checkboxLabelTypography"]
       34 SETTABLEKS                       R6 R5 K7 ["checkboxLabelTypography"]
       36 SETTABLEKS                       R3 R5 K0 ["value"]
       38 GETTABLEKS                       R6 R0 K13 ["editable"]
       40 SETTABLEKS                       R6 R5 K8 ["isEditable"]
       42 GETTABLEKS                       R6 R0 K9 ["set"]
       44 SETTABLEKS                       R6 R5 K9 ["set"]
       46 GETTABLEKS                       R6 R0 K1 ["on"]
       48 SETTABLEKS                       R6 R5 K1 ["on"]
       50 GETTABLEKS                       R6 R0 K2 ["off"]
       52 SETTABLEKS                       R6 R5 K2 ["off"]
       54 GETTABLEKS                       R6 R0 K10 ["when"]
       56 SETTABLEKS                       R6 R5 K10 ["when"]
       58 LENGTH                           R7 R2
       59 LOADN                            R8 0
       60 JUMPIFNOTLT                      R8 R7 ; [+3]
       62 MOVE                             R6 R2
       63 JUMP                             ; [+1]
       64 LOADNIL                          R6
       65 SETTABLEKS                       R6 R5 K11 ["children"]
       67 GETTABLEKS                       R6 R1 K14 ["labels"]
       69 GETTABLEKS                       R7 R1 K15 ["translate"]
       71 CALL                             R4 3 1
       72 RETURN                           R4 1

PROTO_20:
        0 DUPTABLE                         R2 K8 [{[1], ["type"] = "text", ["text"], ["variant"], ["tag"], ["webTag"], ["when"], ["layoutOrder"]}]
        1 GETTABLEKS                       R3 R0 K0 ["id"]
        3 SETTABLEKS                       R3 R2 K0 ["id"]
        5 GETTABLEKS                       R3 R0 K2 ["text"]
        7 SETTABLEKS                       R3 R2 K2 ["text"]
        9 GETTABLEKS                       R3 R0 K3 ["variant"]
       11 SETTABLEKS                       R3 R2 K3 ["variant"]
       13 GETTABLEKS                       R3 R0 K4 ["tag"]
       15 SETTABLEKS                       R3 R2 K4 ["tag"]
       17 GETTABLEKS                       R3 R0 K5 ["webTag"]
       19 SETTABLEKS                       R3 R2 K5 ["webTag"]
       21 GETTABLEKS                       R3 R0 K6 ["when"]
       23 SETTABLEKS                       R3 R2 K6 ["when"]
       25 GETTABLEKS                       R3 R0 K7 ["layoutOrder"]
       27 SETTABLEKS                       R3 R2 K7 ["layoutOrder"]
       29 GETTABLEKS                       R4 R1 K9 ["labels"]
       31 GETTABLEKS                       R5 R0 K0 ["id"]
       33 GETTABLE                         R3 R4 R5
       34 JUMPIFEQKNIL                     R3 ; [+16]
       36 GETTABLEKS                       R4 R3 K2 ["text"]
       38 JUMPIFEQKNIL                     R4 ; [+12]
       40 GETUPVAL                         R4 0
       41 GETTABLEKS                       R5 R3 K2 ["text"]
       43 GETUPVAL                         R6 1
       44 MOVE                             R7 R0
       45 CALL                             R6 1 1
       46 GETTABLEKS                       R7 R1 K10 ["translate"]
       48 CALL                             R4 3 1
       49 SETTABLEKS                       R4 R2 K2 ["text"]
       51 RETURN                           R2 1

PROTO_21:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K11 [{[1], ["type"] = "button", ["action"], ["when"], ["variant"], ["size"], ["href"], ["icon"], ["softEmphasis"], ["isDisabled"]}]
        2 GETTABLEKS                       R4 R0 K0 ["id"]
        4 SETTABLEKS                       R4 R3 K0 ["id"]
        6 GETTABLEKS                       R4 R0 K12 ["invoke"]
        8 SETTABLEKS                       R4 R3 K3 ["action"]
       10 GETTABLEKS                       R4 R0 K4 ["when"]
       12 SETTABLEKS                       R4 R3 K4 ["when"]
       14 GETTABLEKS                       R5 R0 K13 ["emphasis"]
       16 JUMPIFNOTEQKB                    R5 TRUE ; [+3]
       18 LOADK                            R4 K13 ["emphasis"]
       19 JUMP                             ; [+3]
       20 GETTABLEKS                       R5 R0 K5 ["variant"]
       22 ORK                              R4 R5 K14 ["standard"]
       23 SETTABLEKS                       R4 R3 K5 ["variant"]
       25 GETTABLEKS                       R4 R0 K6 ["size"]
       27 SETTABLEKS                       R4 R3 K6 ["size"]
       29 GETTABLEKS                       R4 R0 K7 ["href"]
       31 SETTABLEKS                       R4 R3 K7 ["href"]
       33 GETTABLEKS                       R4 R0 K8 ["icon"]
       35 SETTABLEKS                       R4 R3 K8 ["icon"]
       37 GETTABLEKS                       R4 R0 K9 ["softEmphasis"]
       39 SETTABLEKS                       R4 R3 K9 ["softEmphasis"]
       41 LOADB                            R4 1
       42 GETTABLEKS                       R5 R0 K15 ["disabled"]
       44 JUMPIFEQKB                       R5 TRUE ; [+21]
       46 GETTABLEKS                       R5 R0 K16 ["disabledBy"]
       48 JUMPIFNOTEQKS                    R5 K17 ["notDirty"] ; [+5]
       50 GETTABLEKS                       R5 R1 K18 ["isDirty"]
       52 NOT                              R4 R5
       53 JUMPIF                           R4 ; [+12]
       54 LOADB                            R4 0
       55 GETTABLEKS                       R5 R0 K16 ["disabledBy"]
       57 JUMPIFEQKNIL                     R5 ; [+8]
       59 GETTABLEKS                       R6 R0 K16 ["disabledBy"]
       61 GETTABLE                         R5 R1 R6
       62 JUMPIFEQKB                       R5 TRUE ; [+2]
       64 LOADB                            R4 0 +1
       65 LOADB                            R4 1
       66 SETTABLEKS                       R4 R3 K10 ["isDisabled"]
       68 GETTABLEKS                       R4 R1 K19 ["labels"]
       70 GETTABLEKS                       R5 R1 K20 ["translate"]
       72 CALL                             R2 3 1
       73 RETURN                           R2 1

PROTO_22:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R3 R0 K3 ["kind"]
        9 FASTCALL1                        TYPE R3 ; [+2]
       10 GETIMPORT                        R2 K1 [type]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K4 ["string"] ; [+3]
       15 LOADNIL                          R2
       16 RETURN                           R2 1
       17 GETUPVAL                         R3 0
       18 GETTABLEKS                       R4 R0 K3 ["kind"]
       20 GETTABLE                         R2 R3 R4
       21 JUMPIFNOTEQKNIL                  R2 ; [+3]
       23 LOADNIL                          R3
       24 RETURN                           R3 1
       25 MOVE                             R3 R2
       26 MOVE                             R4 R0
       27 MOVE                             R5 R1
       28 CALL                             R3 2 1
       29 JUMPIFEQKNIL                     R3 ; [+15]
       31 GETTABLEKS                       R4 R0 K5 ["details"]
       33 JUMPIFEQKNIL                     R4 ; [+11]
       35 GETUPVAL                         R4 1
       36 DUPTABLE                         R5 K7 [{"children"}]
       37 GETTABLEKS                       R6 R0 K5 ["details"]
       39 SETTABLEKS                       R6 R5 K6 ["children"]
       41 MOVE                             R6 R1
       42 CALL                             R4 2 1
       43 SETTABLEKS                       R4 R3 K5 ["details"]
       45 JUMPIFEQKNIL                     R3 ; [+24]
       47 NEWTABLE                         R4 0 9
       49 LOADK                            R7 K8 ["variant"]
       50 LOADK                            R8 K9 ["tag"]
       51 LOADK                            R9 K10 ["webTag"]
       52 LOADK                            R10 K11 ["controlWidth"]
       53 LOADK                            R11 K12 ["hideLabel"]
       54 LOADK                            R12 K13 ["hideHint"]
       55 LOADK                            R13 K14 ["size"]
       56 LOADK                            R14 K15 ["layoutOrder"]
       57 LOADK                            R15 K16 ["controlsInline"]
       58 SETLIST                          R4 R7 9 [1]
       60 LOADNIL                          R5
       61 LOADNIL                          R6
       62 FORGPREP                         R4
       63 GETTABLE                         R9 R0 R8
       64 JUMPIFEQKNIL                     R9 ; [+3]
       66 GETTABLE                         R9 R0 R8
       67 SETTABLE                         R9 R3 R8
       68 FORGLOOP                         R4 2 ; [-6]
       70 RETURN                           R3 1

PROTO_23:
        0 LOADB                            R3 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R5 R0
        3 GETIMPORT                        R4 K1 [type]
        5 CALL                             R4 1 1
        6 JUMPIFNOTEQKS                    R4 K2 ["table"] ; [+7]
        8 GETTABLEKS                       R4 R0 K3 ["kind"]
       10 JUMPIFEQKS                       R4 K4 ["Layout"] ; [+2]
       12 LOADB                            R3 0 +1
       13 LOADB                            R3 1
       14 FASTCALL2K                       ASSERT R3 K5 ; [+4]
       16 LOADK                            R4 K5 ["LayoutMaterialize expects a Layout node"]
       17 GETIMPORT                        R2 K7 [assert]
       19 CALL                             R2 2 0
       20 NEWTABLE                         R2 0 0
       22 GETTABLEKS                       R3 R0 K8 ["children"]
       24 JUMPIF                           R3 ; [+2]
       25 NEWTABLE                         R3 0 0
       27 LOADNIL                          R4
       28 LOADNIL                          R5
       29 FORGPREP                         R3
       30 GETUPVAL                         R8 0
       31 MOVE                             R9 R7
       32 MOVE                             R10 R1
       33 CALL                             R8 2 1
       34 JUMPIFEQKNIL                     R8 ; [+8]
       36 FASTCALL2                        TABLE_INSERT R2 R8 ; [+5]
       38 MOVE                             R10 R2
       39 MOVE                             R11 R8
       40 GETIMPORT                        R9 K10 [table.insert]
       42 CALL                             R9 2 0
       43 FORGLOOP                         R3 2 ; [-14]
       45 NEWTABLE                         R3 0 0
       47 GETTABLEKS                       R4 R0 K11 ["footer"]
       49 JUMPIF                           R4 ; [+2]
       50 NEWTABLE                         R4 0 0
       52 LOADNIL                          R5
       53 LOADNIL                          R6
       54 FORGPREP                         R4
       55 GETUPVAL                         R9 0
       56 MOVE                             R10 R8
       57 MOVE                             R11 R1
       58 CALL                             R9 2 1
       59 JUMPIFEQKNIL                     R9 ; [+15]
       61 GETTABLEKS                       R10 R9 K0 ["type"]
       63 JUMPIFNOTEQKS                    R10 K12 ["button"] ; [+4]
       65 LOADK                            R10 K13 ["Small"]
       66 SETTABLEKS                       R10 R9 K14 ["size"]
       68 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       70 MOVE                             R11 R3
       71 MOVE                             R12 R9
       72 GETIMPORT                        R10 K10 [table.insert]
       74 CALL                             R10 2 0
       75 FORGLOOP                         R4 2 ; [-21]
       77 DUPTABLE                         R4 K28 [{"name", "hasContent", "message", "alerts", "sections", "footer", "footerTag", "canEdit", "isSaving", "isDirty", "cannotSave", "validate", "confirm", "effects"}]
       78 GETTABLEKS                       R6 R0 K15 ["name"]
       80 ORK                              R5 R6 K29 ["Form"]
       81 SETTABLEKS                       R5 R4 K15 ["name"]
       83 GETTABLEKS                       R6 R1 K16 ["hasContent"]
       85 JUMPIFNOTEQKNIL                  R6 ; [+3]
       87 LOADB                            R5 1
       88 JUMP                             ; [+2]
       89 GETTABLEKS                       R5 R1 K16 ["hasContent"]
       91 SETTABLEKS                       R5 R4 K16 ["hasContent"]
       93 GETTABLEKS                       R5 R1 K17 ["message"]
       95 SETTABLEKS                       R5 R4 K17 ["message"]
       97 GETTABLEKS                       R5 R1 K18 ["alerts"]
       99 JUMPIF                           R5 ; [+2]
      100 NEWTABLE                         R5 0 0
      102 SETTABLEKS                       R5 R4 K18 ["alerts"]
      104 SETTABLEKS                       R2 R4 K19 ["sections"]
      106 SETTABLEKS                       R3 R4 K11 ["footer"]
      108 GETTABLEKS                       R5 R0 K20 ["footerTag"]
      110 SETTABLEKS                       R5 R4 K20 ["footerTag"]
      112 GETTABLEKS                       R5 R1 K21 ["canEdit"]
      114 SETTABLEKS                       R5 R4 K21 ["canEdit"]
      116 GETTABLEKS                       R5 R1 K22 ["isSaving"]
      118 SETTABLEKS                       R5 R4 K22 ["isSaving"]
      120 GETTABLEKS                       R5 R1 K23 ["isDirty"]
      122 SETTABLEKS                       R5 R4 K23 ["isDirty"]
      124 GETTABLEKS                       R5 R1 K24 ["cannotSave"]
      126 SETTABLEKS                       R5 R4 K24 ["cannotSave"]
      128 GETTABLEKS                       R5 R0 K25 ["validate"]
      130 SETTABLEKS                       R5 R4 K25 ["validate"]
      132 GETTABLEKS                       R5 R0 K26 ["confirm"]
      134 SETTABLEKS                       R5 R4 K26 ["confirm"]
      136 GETTABLEKS                       R5 R0 K27 ["effects"]
      138 SETTABLEKS                       R5 R4 K27 ["effects"]
      140 RETURN                           R4 1

PROTO_24:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADB                            R1 1
        3 RETURN                           R1 1
        4 MOVE                             R1 R0
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 FASTCALL1                        TYPE R5 ; [+3]
        9 MOVE                             R7 R5
       10 GETIMPORT                        R6 K1 [type]
       12 CALL                             R6 1 1
       13 JUMPIFNOTEQKS                    R6 K2 ["table"] ; [+15]
       15 GETTABLEKS                       R6 R5 K3 ["kind"]
       17 JUMPIFNOTEQKS                    R6 K4 ["Expect"] ; [+11]
       19 GETTABLEKS                       R6 R5 K5 ["when"]
       21 JUMPIFEQKB                       R6 FALSE ; [+7]
       23 GETTABLEKS                       R6 R5 K6 ["that"]
       25 JUMPIFNOTEQKB                    R6 FALSE ; [+3]
       27 LOADB                            R6 0
       28 RETURN                           R6 1
       29 FORGLOOP                         R1 2 ; [-22]
       31 LOADB                            R1 1
       32 RETURN                           R1 1

PROTO_25:
        0 JUMPIFNOTEQKNIL                  R0 ; [+3]
        2 LOADNIL                          R1
        3 RETURN                           R1 1
        4 MOVE                             R1 R0
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 FASTCALL1                        TYPE R5 ; [+3]
        9 MOVE                             R7 R5
       10 GETIMPORT                        R6 K1 [type]
       12 CALL                             R6 1 1
       13 JUMPIFNOTEQKS                    R6 K2 ["table"] ; [+12]
       15 GETTABLEKS                       R6 R5 K3 ["kind"]
       17 JUMPIFNOTEQKS                    R6 K4 ["Confirm"] ; [+8]
       19 GETTABLEKS                       R6 R5 K5 ["when"]
       21 JUMPIFEQKB                       R6 FALSE ; [+4]
       23 GETTABLEKS                       R6 R5 K6 ["name"]
       25 RETURN                           R6 1
       26 FORGLOOP                         R1 2 ; [-19]
       28 LOADNIL                          R1
       29 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["form"]
       11 GETTABLEKS                       R2 R2 K7 ["FormDocument"]
       13 CALL                             R1 1 1
       14 NEWTABLE                         R2 4 0
       16 DUPCLOSURE                       R3 K8 [PROTO_0]
       17 CAPTURE                          VAL R1
       18 DUPTABLE                         R4 K19 [{["id"] = True, ["kind"] = True, ["type"] = True, ["when"] = True, ["variant"] = True, ["children"] = True, ["tag"] = True, ["webTag"] = True, ["layoutOrder"] = True}]
       19 DUPCLOSURE                       R5 K20 [PROTO_1]
       20 CAPTURE                          VAL R4
       21 DUPCLOSURE                       R6 K21 [PROTO_2]
       22 CAPTURE                          VAL R1
       23 LOADNIL                          R7
       24 NEWCLOSURE                       R8 P3
       25 CAPTURE                          REF R7
       26 DUPTABLE                         R9 K40 [{"Tabs", "Tab", "Group", "Table", "TextInput", "TextArea", "Segmented", "Media", "Icon", "Divider", "Menu", "Entity", "Choice", "Countries", "Money", "Switch", "Note", "Action"}]
       27 DUPCLOSURE                       R10 K41 [PROTO_4]
       28 CAPTURE                          VAL R3
       29 CAPTURE                          VAL R8
       30 SETTABLEKS                       R10 R9 K22 ["Tabs"]
       32 DUPCLOSURE                       R10 K42 [PROTO_5]
       33 CAPTURE                          VAL R3
       34 CAPTURE                          VAL R8
       35 SETTABLEKS                       R10 R9 K23 ["Tab"]
       37 DUPCLOSURE                       R10 K43 [PROTO_6]
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R8
       40 SETTABLEKS                       R10 R9 K24 ["Group"]
       42 DUPCLOSURE                       R10 K44 [PROTO_7]
       43 CAPTURE                          VAL R3
       44 SETTABLEKS                       R10 R9 K25 ["Table"]
       46 DUPCLOSURE                       R10 K45 [PROTO_8]
       47 CAPTURE                          VAL R3
       48 SETTABLEKS                       R10 R9 K26 ["TextInput"]
       50 DUPCLOSURE                       R10 K46 [PROTO_9]
       51 CAPTURE                          VAL R3
       52 SETTABLEKS                       R10 R9 K27 ["TextArea"]
       54 DUPCLOSURE                       R10 K47 [PROTO_10]
       55 CAPTURE                          VAL R3
       56 SETTABLEKS                       R10 R9 K28 ["Segmented"]
       58 DUPCLOSURE                       R10 K48 [PROTO_11]
       59 CAPTURE                          VAL R3
       60 SETTABLEKS                       R10 R9 K29 ["Media"]
       62 DUPCLOSURE                       R10 K49 [PROTO_12]
       63 CAPTURE                          VAL R3
       64 SETTABLEKS                       R10 R9 K30 ["Icon"]
       66 DUPCLOSURE                       R10 K50 [PROTO_13]
       67 CAPTURE                          VAL R3
       68 SETTABLEKS                       R10 R9 K31 ["Divider"]
       70 DUPCLOSURE                       R10 K51 [PROTO_14]
       71 CAPTURE                          VAL R3
       72 CAPTURE                          VAL R8
       73 SETTABLEKS                       R10 R9 K32 ["Menu"]
       75 DUPCLOSURE                       R10 K52 [PROTO_15]
       76 CAPTURE                          VAL R3
       77 SETTABLEKS                       R10 R9 K33 ["Entity"]
       79 DUPCLOSURE                       R10 K53 [PROTO_16]
       80 CAPTURE                          VAL R8
       81 CAPTURE                          VAL R3
       82 SETTABLEKS                       R10 R9 K34 ["Choice"]
       84 DUPCLOSURE                       R10 K54 [PROTO_17]
       85 CAPTURE                          VAL R3
       86 SETTABLEKS                       R10 R9 K35 ["Countries"]
       88 DUPCLOSURE                       R10 K55 [PROTO_18]
       89 CAPTURE                          VAL R8
       90 CAPTURE                          VAL R3
       91 SETTABLEKS                       R10 R9 K36 ["Money"]
       93 DUPCLOSURE                       R10 K56 [PROTO_19]
       94 CAPTURE                          VAL R8
       95 CAPTURE                          VAL R3
       96 SETTABLEKS                       R10 R9 K37 ["Switch"]
       98 DUPCLOSURE                       R10 K57 [PROTO_20]
       99 CAPTURE                          VAL R6
      100 CAPTURE                          VAL R5
      101 SETTABLEKS                       R10 R9 K38 ["Note"]
      103 DUPCLOSURE                       R10 K58 [PROTO_21]
      104 CAPTURE                          VAL R3
      105 SETTABLEKS                       R10 R9 K39 ["Action"]
      107 GETTABLEKS                       R10 R9 K37 ["Switch"]
      109 SETTABLEKS                       R10 R9 K59 ["Toggle"]
      111 DUPCLOSURE                       R7 K60 [PROTO_22]
      112 CAPTURE                          VAL R9
      113 CAPTURE                          VAL R8
      114 NEWCLOSURE                       R10 P23
      115 CAPTURE                          REF R7
      116 SETTABLEKS                       R10 R2 K61 ["document"]
      118 DUPCLOSURE                       R10 K62 [PROTO_24]
      119 SETTABLEKS                       R10 R2 K63 ["expectsPass"]
      121 DUPCLOSURE                       R10 K64 [PROTO_25]
      122 SETTABLEKS                       R10 R2 K65 ["firstConfirm"]
      124 CLOSEUPVALS                      R7
      125 RETURN                           R2 1
