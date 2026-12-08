PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["UniqueId"]
        3 RETURN                           R0 1

PROTO_1:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 JUMPIFNOT                        R1 ; [+6]
        7 FASTCALL1                        TOSTRING R2 ; [+3]
        8 MOVE                             R4 R2
        9 GETIMPORT                        R3 K3 [tostring]
       11 CALL                             R3 1 1
       12 RETURN                           R3 1
       13 LOADK                            R3 K4 ["00000000-0000-0000-0000-000000000000"]
       14 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["GetInstanceByRfc4122String"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_3:
        0 LOADK                            R3 K0 ["UniqueIdLookupService"]
        1 NAMECALL                         R1 R0 K1 ["GetService"]
        3 CALL                             R1 2 1
        4 NEWCLOSURE                       R2 P0
        5 CAPTURE                          VAL R1
        6 RETURN                           R2 1

PROTO_4:
        0 LOADK                            R3 K0 ["Terrain"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+3]
        5 LOADNIL                          R1
        6 LOADNIL                          R2
        7 RETURN                           R1 2
        8 LOADK                            R3 K2 ["BasePart"]
        9 NAMECALL                         R1 R0 K1 ["IsA"]
       11 CALL                             R1 2 1
       12 JUMPIFNOT                        R1 ; [+5]
       13 GETTABLEKS                       R1 R0 K3 ["CFrame"]
       15 GETTABLEKS                       R2 R0 K4 ["Size"]
       17 RETURN                           R1 2
       18 LOADK                            R3 K5 ["Model"]
       19 NAMECALL                         R1 R0 K1 ["IsA"]
       21 CALL                             R1 2 1
       22 JUMPIFNOT                        R1 ; [+10]
       23 NAMECALL                         R1 R0 K6 ["GetBoundingBox"]
       25 CALL                             R1 1 2
       26 LOADK                            R3 K7 [{0, 0, 0}]
       27 JUMPIFNOTEQ                      R2 R3 ; [+4]
       29 LOADNIL                          R3
       30 LOADNIL                          R4
       31 RETURN                           R3 2
       32 RETURN                           R1 2
       33 LOADNIL                          R1
       34 LOADNIL                          R2
       35 RETURN                           R1 2

PROTO_5:
        0 LOADK                            R4 K0 ["Terrain"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 JUMPIFNOT                        R2 ; [+2]
        5 LOADNIL                          R1
        6 JUMP                             ; [+26]
        7 LOADK                            R4 K2 ["BasePart"]
        8 NAMECALL                         R2 R0 K1 ["IsA"]
       10 CALL                             R2 2 1
       11 JUMPIFNOT                        R2 ; [+5]
       12 GETTABLEKS                       R1 R0 K3 ["CFrame"]
       14 GETTABLEKS                       R2 R0 K4 ["Size"]
       16 JUMP                             ; [+16]
       17 LOADK                            R4 K5 ["Model"]
       18 NAMECALL                         R2 R0 K1 ["IsA"]
       20 CALL                             R2 2 1
       21 JUMPIFNOT                        R2 ; [+10]
       22 NAMECALL                         R2 R0 K6 ["GetBoundingBox"]
       24 CALL                             R2 1 2
       25 LOADK                            R4 K7 [{0, 0, 0}]
       26 JUMPIFNOTEQ                      R3 R4 ; [+3]
       28 LOADNIL                          R1
       29 JUMP                             ; [+3]
       30 MOVE                             R1 R2
       31 JUMP                             ; [+1]
       32 LOADNIL                          R1
       33 JUMPIFNOTEQKNIL                  R1 ; [+3]
       35 LOADNIL                          R2
       36 RETURN                           R2 1
       37 DUPTABLE                         R2 K11 [{"x", "y", "z"}]
       38 GETTABLEKS                       R3 R1 K12 ["Position"]
       40 GETTABLEKS                       R3 R3 K13 ["X"]
       42 SETTABLEKS                       R3 R2 K8 ["x"]
       44 GETTABLEKS                       R3 R1 K12 ["Position"]
       46 GETTABLEKS                       R3 R3 K14 ["Y"]
       48 SETTABLEKS                       R3 R2 K9 ["y"]
       50 GETTABLEKS                       R3 R1 K12 ["Position"]
       52 GETTABLEKS                       R3 R3 K15 ["Z"]
       54 SETTABLEKS                       R3 R2 K10 ["z"]
       56 RETURN                           R2 1

PROTO_6:
        0 LOADK                            R6 K0 ["Terrain"]
        1 NAMECALL                         R4 R0 K1 ["IsA"]
        3 CALL                             R4 2 1
        4 JUMPIFNOT                        R4 ; [+3]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 JUMP                             ; [+29]
        8 LOADK                            R6 K2 ["BasePart"]
        9 NAMECALL                         R4 R0 K1 ["IsA"]
       11 CALL                             R4 2 1
       12 JUMPIFNOT                        R4 ; [+5]
       13 GETTABLEKS                       R2 R0 K3 ["CFrame"]
       15 GETTABLEKS                       R3 R0 K4 ["Size"]
       17 JUMP                             ; [+19]
       18 LOADK                            R6 K5 ["Model"]
       19 NAMECALL                         R4 R0 K1 ["IsA"]
       21 CALL                             R4 2 1
       22 JUMPIFNOT                        R4 ; [+12]
       23 NAMECALL                         R4 R0 K6 ["GetBoundingBox"]
       25 CALL                             R4 1 2
       26 LOADK                            R6 K7 [{0, 0, 0}]
       27 JUMPIFNOTEQ                      R5 R6 ; [+4]
       29 LOADNIL                          R2
       30 LOADNIL                          R3
       31 JUMP                             ; [+5]
       32 MOVE                             R2 R4
       33 MOVE                             R3 R5
       34 JUMP                             ; [+2]
       35 LOADNIL                          R2
       36 LOADNIL                          R3
       37 JUMPIFEQKNIL                     R1 ; [+5]
       39 JUMPIFEQKNIL                     R2 ; [+3]
       41 JUMPIFNOTEQKNIL                  R3 ; [+3]
       43 LOADNIL                          R4
       44 RETURN                           R4 1
       45 GETTABLEKS                       R7 R1 K8 ["x"]
       47 GETTABLEKS                       R8 R1 K9 ["y"]
       49 GETTABLEKS                       R9 R1 K10 ["z"]
       51 FASTCALL                         VECTOR ; [+2]
       52 GETIMPORT                        R6 K13 [Vector3.new]
       54 CALL                             R6 3 1
       55 NAMECALL                         R4 R2 K14 ["PointToObjectSpace"]
       57 CALL                             R4 2 1
       58 DIVK                             R6 R3 K15 [2]
       59 LOADK                            R7 K16 [{0.5, 0.5, 0.5}]
       60 ADD                              R5 R6 R7
       61 LOADB                            R6 0
       62 GETTABLEKS                       R8 R4 K17 ["X"]
       64 FASTCALL1                        MATH_ABS R8 ; [+2]
       65 GETIMPORT                        R7 K20 [math.abs]
       67 CALL                             R7 1 1
       68 GETTABLEKS                       R8 R5 K17 ["X"]
       70 JUMPIFNOTLE                      R7 R8 ; [+24]
       72 LOADB                            R6 0
       73 GETTABLEKS                       R8 R4 K21 ["Y"]
       75 FASTCALL1                        MATH_ABS R8 ; [+2]
       76 GETIMPORT                        R7 K20 [math.abs]
       78 CALL                             R7 1 1
       79 GETTABLEKS                       R8 R5 K21 ["Y"]
       81 JUMPIFNOTLE                      R7 R8 ; [+13]
       83 GETTABLEKS                       R8 R4 K22 ["Z"]
       85 FASTCALL1                        MATH_ABS R8 ; [+2]
       86 GETIMPORT                        R7 K20 [math.abs]
       88 CALL                             R7 1 1
       89 GETTABLEKS                       R8 R5 K22 ["Z"]
       91 JUMPIFLE                         R7 R8 ; [+2]
       93 LOADB                            R6 0 +1
       94 LOADB                            R6 1
       95 RETURN                           R6 1

PROTO_7:
        0 JUMPIFNOTEQKNIL                  R0 ; [+7]
        2 DUPTABLE                         R3 K5 [{[1] = "00000000-0000-0000-0000-000000000000", ["className"] = "", ["names"]}]
        3 NEWTABLE                         R4 0 0
        5 SETTABLEKS                       R4 R3 K4 ["names"]
        7 RETURN                           R3 1
        8 NEWTABLE                         R3 0 0
       10 MOVE                             R4 R0
       11 JUMPIFEQKNIL                     R4 ; [+18]
       13 LOADK                            R7 K6 ["DataModel"]
       14 NAMECALL                         R5 R4 K7 ["IsA"]
       16 CALL                             R5 2 1
       17 JUMPIF                           R5 ; [+12]
       18 LOADN                            R7 1
       19 GETTABLEKS                       R8 R4 K8 ["Name"]
       21 FASTCALL3                        TABLE_INSERT R3 R7 R8
       23 MOVE                             R6 R3
       24 GETIMPORT                        R5 K11 [table.insert]
       26 CALL                             R5 3 0
       27 GETTABLEKS                       R4 R4 K12 ["Parent"]
       29 JUMPBACK                         ; [-19]
       30 DUPTABLE                         R5 K14 [{"uniqueId", "className", "names", "position"}]
       31 JUMPIFNOTEQKS                    R1 K15 ["playClient"] ; [+3]
       33 LOADK                            R6 K1 ["00000000-0000-0000-0000-000000000000"]
       34 JUMP                             ; [+15]
       35 NEWCLOSURE                       R8 P0
       36 CAPTURE                          VAL R0
       37 FASTPCALL                        pcall 1 ; [+2]
       38 GETIMPORT                        R7 K17 [pcall]
       40 CALL                             R7 1 2
       41 JUMPIFNOT                        R7 ; [+7]
       42 FASTCALL1                        TOSTRING R8 ; [+3]
       43 MOVE                             R10 R8
       44 GETIMPORT                        R9 K19 [tostring]
       46 CALL                             R9 1 1
       47 MOVE                             R6 R9
       48 JUMP                             ; [+1]
       49 LOADK                            R6 K1 ["00000000-0000-0000-0000-000000000000"]
       50 SETTABLEKS                       R6 R5 K0 ["uniqueId"]
       52 GETTABLEKS                       R6 R0 K20 ["ClassName"]
       54 SETTABLEKS                       R6 R5 K2 ["className"]
       56 JUMPIFNOTEQKNIL                  R4 ; [+4]
       58 NEWTABLE                         R6 0 0
       60 JUMP                             ; [+1]
       61 MOVE                             R6 R3
       62 SETTABLEKS                       R6 R5 K4 ["names"]
       64 MOVE                             R6 R2
       65 JUMPIF                           R6 ; [+56]
       66 LOADK                            R10 K21 ["Terrain"]
       67 NAMECALL                         R8 R0 K7 ["IsA"]
       69 CALL                             R8 2 1
       70 JUMPIFNOT                        R8 ; [+2]
       71 LOADNIL                          R7
       72 JUMP                             ; [+26]
       73 LOADK                            R10 K22 ["BasePart"]
       74 NAMECALL                         R8 R0 K7 ["IsA"]
       76 CALL                             R8 2 1
       77 JUMPIFNOT                        R8 ; [+5]
       78 GETTABLEKS                       R7 R0 K23 ["CFrame"]
       80 GETTABLEKS                       R8 R0 K24 ["Size"]
       82 JUMP                             ; [+16]
       83 LOADK                            R10 K25 ["Model"]
       84 NAMECALL                         R8 R0 K7 ["IsA"]
       86 CALL                             R8 2 1
       87 JUMPIFNOT                        R8 ; [+10]
       88 NAMECALL                         R8 R0 K26 ["GetBoundingBox"]
       90 CALL                             R8 1 2
       91 LOADK                            R10 K27 [{0, 0, 0}]
       92 JUMPIFNOTEQ                      R9 R10 ; [+3]
       94 LOADNIL                          R7
       95 JUMP                             ; [+3]
       96 MOVE                             R7 R8
       97 JUMP                             ; [+1]
       98 LOADNIL                          R7
       99 JUMPIFNOTEQKNIL                  R7 ; [+3]
      101 LOADNIL                          R6
      102 JUMP                             ; [+19]
      103 DUPTABLE                         R6 K31 [{"x", "y", "z"}]
      104 GETTABLEKS                       R8 R7 K32 ["Position"]
      106 GETTABLEKS                       R8 R8 K33 ["X"]
      108 SETTABLEKS                       R8 R6 K28 ["x"]
      110 GETTABLEKS                       R8 R7 K32 ["Position"]
      112 GETTABLEKS                       R8 R8 K34 ["Y"]
      114 SETTABLEKS                       R8 R6 K29 ["y"]
      116 GETTABLEKS                       R8 R7 K32 ["Position"]
      118 GETTABLEKS                       R8 R8 K35 ["Z"]
      120 SETTABLEKS                       R8 R6 K30 ["z"]
      122 SETTABLEKS                       R6 R5 K13 ["position"]
      124 RETURN                           R5 1

PROTO_8:
        0 LENGTH                           R2 R0
        1 JUMPIFNOTEQKN                    R2 K0 [0] ; [+3]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 MOVE                             R2 R1
        6 MOVE                             R3 R0
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 LOADNIL                          R8
       11 NAMECALL                         R9 R2 K1 ["GetChildren"]
       13 CALL                             R9 1 3
       14 FORGPREP                         R9
       15 GETTABLEKS                       R14 R13 K2 ["Name"]
       17 JUMPIFNOTEQ                      R14 R7 ; [+6]
       19 JUMPIFEQKNIL                     R8 ; [+3]
       21 LOADNIL                          R14
       22 RETURN                           R14 1
       23 MOVE                             R8 R13
       24 FORGLOOP                         R9 2 ; [-10]
       26 JUMPIFNOTEQKNIL                  R8 ; [+3]
       28 LOADNIL                          R9
       29 RETURN                           R9 1
       30 MOVE                             R2 R8
       31 FORGLOOP                         R3 2 ; [-22]
       33 RETURN                           R2 1

PROTO_9:
        0 JUMPIFNOTEQKNIL                  R0 ; [+4]
        2 LOADNIL                          R3
        3 DUPTABLE                         R4 K2 [{[1] = "none"}]
        4 RETURN                           R3 2
        5 GETTABLEKS                       R3 R0 K3 ["position"]
        7 GETTABLEKS                       R4 R0 K4 ["uniqueId"]
        9 JUMPIFEQKS                       R4 K5 ["00000000-0000-0000-0000-000000000000"] ; [+23]
       11 MOVE                             R4 R2
       12 GETTABLEKS                       R5 R0 K4 ["uniqueId"]
       14 CALL                             R4 1 1
       15 JUMPIFEQKNIL                     R4 ; [+17]
       17 MOVE                             R7 R1
       18 NAMECALL                         R5 R4 K6 ["IsDescendantOf"]
       20 CALL                             R5 2 1
       21 JUMPIFNOT                        R5 ; [+11]
       22 GETTABLEKS                       R5 R4 K7 ["ClassName"]
       24 GETTABLEKS                       R6 R0 K8 ["className"]
       26 JUMPIFNOTEQ                      R5 R6 ; [+6]
       28 MOVE                             R5 R4
       29 DUPTABLE                         R6 K10 [{[1] = "uniqueId", ["worldPosition"]}]
       30 SETTABLEKS                       R3 R6 K9 ["worldPosition"]
       32 RETURN                           R5 2
       33 GETUPVAL                         R4 0
       34 GETTABLEKS                       R5 R0 K11 ["names"]
       36 MOVE                             R6 R1
       37 CALL                             R4 2 1
       38 JUMPIFEQKNIL                     R4 ; [+7]
       40 GETTABLEKS                       R5 R4 K7 ["ClassName"]
       42 GETTABLEKS                       R6 R0 K8 ["className"]
       44 JUMPIFEQ                         R5 R6 ; [+6]
       46 LOADNIL                          R5
       47 DUPTABLE                         R6 K12 [{[1] = "none", ["worldPosition"]}]
       48 SETTABLEKS                       R3 R6 K9 ["worldPosition"]
       50 RETURN                           R5 2
       51 MOVE                             R5 R4
       52 DUPTABLE                         R6 K15 [{[1] = "path", ["inPlace"], ["worldPosition"]}]
       53 GETUPVAL                         R7 1
       54 MOVE                             R8 R4
       55 MOVE                             R9 R3
       56 CALL                             R7 2 1
       57 SETTABLEKS                       R7 R6 K14 ["inPlace"]
       59 SETTABLEKS                       R3 R6 K9 ["worldPosition"]
       61 RETURN                           R5 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Adapters"]
       11 GETTABLEKS                       R2 R2 K7 ["Persistence"]
       13 GETTABLEKS                       R2 R2 K8 ["CommonTypes"]
       15 CALL                             R1 1 1
       16 DUPCLOSURE                       R2 K9 [PROTO_1]
       17 DUPCLOSURE                       R3 K10 [PROTO_3]
       18 DUPCLOSURE                       R4 K11 [PROTO_4]
       19 DUPCLOSURE                       R5 K12 [PROTO_5]
       20 DUPCLOSURE                       R6 K13 [PROTO_6]
       21 DUPCLOSURE                       R7 K14 [PROTO_7]
       22 DUPCLOSURE                       R8 K15 [PROTO_8]
       23 DUPCLOSURE                       R9 K16 [PROTO_9]
       24 CAPTURE                          VAL R8
       25 CAPTURE                          VAL R6
       26 DUPTABLE                         R10 K24 [{["NIL_UNIQUE_ID"] = "00000000-0000-0000-0000-000000000000", ["POSITION_TOLERANCE"] = 0.5, ["fromInstance"], ["resolve"], ["lookUpUniqueId"]}]
       27 SETTABLEKS                       R7 R10 K21 ["fromInstance"]
       29 SETTABLEKS                       R9 R10 K22 ["resolve"]
       31 SETTABLEKS                       R3 R10 K23 ["lookUpUniqueId"]
       33 RETURN                           R10 1
