PROTO_0:
        0 GETTABLE                         R3 R1 R0
        1 JUMPIFNOTEQKS                    R0 K0 ["Id"] ; [+7]
        3 FASTCALL1                        TONUMBER R3 ; [+3]
        4 MOVE                             R5 R3
        5 GETIMPORT                        R4 K2 [tonumber]
        7 CALL                             R4 1 1
        8 RETURN                           R4 1
        9 JUMPIFNOT                        R2 ; [+15]
       10 JUMPIFNOTEQKS                    R0 K3 ["OK"] ; [+14]
       12 GETTABLEKS                       R5 R1 K0 ["Id"]
       14 GETTABLE                         R4 R2 R5
       15 JUMPIFNOT                        R4 ; [+8]
       16 GETTABLEKS                       R6 R1 K0 ["Id"]
       18 GETTABLE                         R5 R2 R6
       19 LENGTH                           R4 R5
       20 JUMPIFNOTEQKN                    R4 K4 [0] ; [+3]
       22 LOADK                            R4 K5 ["fixed"]
       23 RETURN                           R4 1
       24 RETURN                           R3 1
       25 FASTCALL1                        TYPE R3 ; [+3]
       26 MOVE                             R6 R3
       27 GETIMPORT                        R5 K7 [type]
       29 CALL                             R5 1 1
       30 JUMPIFNOTEQKS                    R5 K8 ["userdata"] ; [+7]
       32 FASTCALL1                        TOSTRING R3 ; [+3]
       33 MOVE                             R5 R3
       34 GETIMPORT                        R4 K10 [tostring]
       36 CALL                             R4 1 1
       37 RETURN                           R4 1
       38 MOVE                             R4 R3
       39 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETIMPORT                        R3 K3 [Enum.SortDirection.Descending]
        3 JUMPIFNOTEQ                      R2 R3 ; [+94]
        5 GETUPVAL                         R4 1
        6 GETUPVAL                         R5 2
        7 GETTABLE                         R6 R0 R4
        8 JUMPIFNOTEQKS                    R4 K4 ["Id"] ; [+8]
       10 FASTCALL1                        TONUMBER R6 ; [+3]
       11 MOVE                             R8 R6
       12 GETIMPORT                        R7 K6 [tonumber]
       14 CALL                             R7 1 1
       15 MOVE                             R3 R7
       16 JUMP                             ; [+32]
       17 JUMPIFNOT                        R5 ; [+16]
       18 JUMPIFNOTEQKS                    R4 K7 ["OK"] ; [+15]
       20 GETTABLEKS                       R8 R0 K4 ["Id"]
       22 GETTABLE                         R7 R5 R8
       23 JUMPIFNOT                        R7 ; [+8]
       24 GETTABLEKS                       R9 R0 K4 ["Id"]
       26 GETTABLE                         R8 R5 R9
       27 LENGTH                           R7 R8
       28 JUMPIFNOTEQKN                    R7 K8 [0] ; [+3]
       30 LOADK                            R3 K9 ["fixed"]
       31 JUMP                             ; [+17]
       32 MOVE                             R3 R6
       33 JUMP                             ; [+15]
       34 FASTCALL1                        TYPE R6 ; [+3]
       35 MOVE                             R8 R6
       36 GETIMPORT                        R7 K11 [type]
       38 CALL                             R7 1 1
       39 JUMPIFNOTEQKS                    R7 K12 ["userdata"] ; [+8]
       41 FASTCALL1                        TOSTRING R6 ; [+3]
       42 MOVE                             R8 R6
       43 GETIMPORT                        R7 K14 [tostring]
       45 CALL                             R7 1 1
       46 MOVE                             R3 R7
       47 JUMP                             ; [+1]
       48 MOVE                             R3 R6
       49 GETUPVAL                         R5 1
       50 GETUPVAL                         R6 2
       51 GETTABLE                         R7 R1 R5
       52 JUMPIFNOTEQKS                    R5 K4 ["Id"] ; [+8]
       54 FASTCALL1                        TONUMBER R7 ; [+3]
       55 MOVE                             R9 R7
       56 GETIMPORT                        R8 K6 [tonumber]
       58 CALL                             R8 1 1
       59 MOVE                             R4 R8
       60 JUMP                             ; [+32]
       61 JUMPIFNOT                        R6 ; [+16]
       62 JUMPIFNOTEQKS                    R5 K7 ["OK"] ; [+15]
       64 GETTABLEKS                       R9 R1 K4 ["Id"]
       66 GETTABLE                         R8 R6 R9
       67 JUMPIFNOT                        R8 ; [+8]
       68 GETTABLEKS                       R10 R1 K4 ["Id"]
       70 GETTABLE                         R9 R6 R10
       71 LENGTH                           R8 R9
       72 JUMPIFNOTEQKN                    R8 K8 [0] ; [+3]
       74 LOADK                            R4 K9 ["fixed"]
       75 JUMP                             ; [+17]
       76 MOVE                             R4 R7
       77 JUMP                             ; [+15]
       78 FASTCALL1                        TYPE R7 ; [+3]
       79 MOVE                             R9 R7
       80 GETIMPORT                        R8 K11 [type]
       82 CALL                             R8 1 1
       83 JUMPIFNOTEQKS                    R8 K12 ["userdata"] ; [+8]
       85 FASTCALL1                        TOSTRING R7 ; [+3]
       86 MOVE                             R9 R7
       87 GETIMPORT                        R8 K14 [tostring]
       89 CALL                             R8 1 1
       90 MOVE                             R4 R8
       91 JUMP                             ; [+1]
       92 MOVE                             R4 R7
       93 JUMPIFLT                         R3 R4 ; [+2]
       95 LOADB                            R2 0 +1
       96 LOADB                            R2 1
       97 RETURN                           R2 1
       98 GETUPVAL                         R4 1
       99 GETUPVAL                         R5 2
      100 GETTABLE                         R6 R0 R4
      101 JUMPIFNOTEQKS                    R4 K4 ["Id"] ; [+8]
      103 FASTCALL1                        TONUMBER R6 ; [+3]
      104 MOVE                             R8 R6
      105 GETIMPORT                        R7 K6 [tonumber]
      107 CALL                             R7 1 1
      108 MOVE                             R3 R7
      109 JUMP                             ; [+32]
      110 JUMPIFNOT                        R5 ; [+16]
      111 JUMPIFNOTEQKS                    R4 K7 ["OK"] ; [+15]
      113 GETTABLEKS                       R8 R0 K4 ["Id"]
      115 GETTABLE                         R7 R5 R8
      116 JUMPIFNOT                        R7 ; [+8]
      117 GETTABLEKS                       R9 R0 K4 ["Id"]
      119 GETTABLE                         R8 R5 R9
      120 LENGTH                           R7 R8
      121 JUMPIFNOTEQKN                    R7 K8 [0] ; [+3]
      123 LOADK                            R3 K9 ["fixed"]
      124 JUMP                             ; [+17]
      125 MOVE                             R3 R6
      126 JUMP                             ; [+15]
      127 FASTCALL1                        TYPE R6 ; [+3]
      128 MOVE                             R8 R6
      129 GETIMPORT                        R7 K11 [type]
      131 CALL                             R7 1 1
      132 JUMPIFNOTEQKS                    R7 K12 ["userdata"] ; [+8]
      134 FASTCALL1                        TOSTRING R6 ; [+3]
      135 MOVE                             R8 R6
      136 GETIMPORT                        R7 K14 [tostring]
      138 CALL                             R7 1 1
      139 MOVE                             R3 R7
      140 JUMP                             ; [+1]
      141 MOVE                             R3 R6
      142 GETUPVAL                         R5 1
      143 GETUPVAL                         R6 2
      144 GETTABLE                         R7 R1 R5
      145 JUMPIFNOTEQKS                    R5 K4 ["Id"] ; [+8]
      147 FASTCALL1                        TONUMBER R7 ; [+3]
      148 MOVE                             R9 R7
      149 GETIMPORT                        R8 K6 [tonumber]
      151 CALL                             R8 1 1
      152 MOVE                             R4 R8
      153 JUMP                             ; [+32]
      154 JUMPIFNOT                        R6 ; [+16]
      155 JUMPIFNOTEQKS                    R5 K7 ["OK"] ; [+15]
      157 GETTABLEKS                       R9 R1 K4 ["Id"]
      159 GETTABLE                         R8 R6 R9
      160 JUMPIFNOT                        R8 ; [+8]
      161 GETTABLEKS                       R10 R1 K4 ["Id"]
      163 GETTABLE                         R9 R6 R10
      164 LENGTH                           R8 R9
      165 JUMPIFNOTEQKN                    R8 K8 [0] ; [+3]
      167 LOADK                            R4 K9 ["fixed"]
      168 JUMP                             ; [+17]
      169 MOVE                             R4 R7
      170 JUMP                             ; [+15]
      171 FASTCALL1                        TYPE R7 ; [+3]
      172 MOVE                             R9 R7
      173 GETIMPORT                        R8 K11 [type]
      175 CALL                             R8 1 1
      176 JUMPIFNOTEQKS                    R8 K12 ["userdata"] ; [+8]
      178 FASTCALL1                        TOSTRING R7 ; [+3]
      179 MOVE                             R9 R7
      180 GETIMPORT                        R8 K14 [tostring]
      182 CALL                             R8 1 1
      183 MOVE                             R4 R8
      184 JUMP                             ; [+1]
      185 MOVE                             R4 R7
      186 JUMPIFLT                         R4 R3 ; [+2]
      188 LOADB                            R2 0 +1
      189 LOADB                            R2 1
      190 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R4 0
        1 NEWTABLE                         R5 0 0
        3 MOVE                             R6 R0
        4 CALL                             R4 2 1
        5 GETUPVAL                         R5 1
        6 MOVE                             R6 R4
        7 NEWCLOSURE                       R7 P0
        8 CAPTURE                          VAL R2
        9 CAPTURE                          VAL R1
       10 CAPTURE                          VAL R3
       11 CALL                             R5 2 0
       12 RETURN                           R4 1

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 NEWTABLE                         R4 0 0
        6 MOVE                             R5 R0
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 GETTABLEKS                       R10 R9 K0 ["Id"]
       12 SETTABLE                         R9 R2 R10
       13 FORGLOOP                         R5 2 ; [-4]
       15 MOVE                             R5 R1
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 GETTABLEKS                       R10 R9 K0 ["Id"]
       21 SETTABLE                         R9 R2 R10
       22 FORGLOOP                         R5 2 ; [-4]
       24 MOVE                             R5 R0
       25 LOADNIL                          R6
       26 LOADNIL                          R7
       27 FORGPREP                         R5
       28 GETTABLEKS                       R11 R9 K0 ["Id"]
       30 GETTABLE                         R10 R3 R11
       31 JUMPIF                           R10 ; [+13]
       32 GETTABLEKS                       R13 R9 K0 ["Id"]
       34 GETTABLE                         R12 R2 R13
       35 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       37 MOVE                             R11 R4
       38 GETIMPORT                        R10 K3 [table.insert]
       40 CALL                             R10 2 0
       41 GETTABLEKS                       R10 R9 K0 ["Id"]
       43 LOADB                            R11 1
       44 SETTABLE                         R11 R3 R10
       45 FORGLOOP                         R5 2 ; [-18]
       47 MOVE                             R5 R1
       48 LOADNIL                          R6
       49 LOADNIL                          R7
       50 FORGPREP                         R5
       51 GETTABLEKS                       R11 R9 K0 ["Id"]
       53 GETTABLE                         R10 R3 R11
       54 JUMPIF                           R10 ; [+13]
       55 GETTABLEKS                       R13 R9 K0 ["Id"]
       57 GETTABLE                         R12 R2 R13
       58 FASTCALL2                        TABLE_INSERT R4 R12 ; [+4]
       60 MOVE                             R11 R4
       61 GETIMPORT                        R10 K3 [table.insert]
       63 CALL                             R10 2 0
       64 GETTABLEKS                       R10 R9 K0 ["Id"]
       66 LOADB                            R11 1
       67 SETTABLE                         R11 R3 R10
       68 FORGLOOP                         R5 2 ; [-18]
       70 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 DUPTABLE                         R4 K1 [{"Dialog"}]
        3 GETTABLEKS                       R5 R1 K2 ["Open"]
        5 SETTABLEKS                       R5 R4 K0 ["Dialog"]
        7 CALL                             R2 2 -1
        8 RETURN                           R2 -1

PROTO_5:
        0 GETTABLEKS                       R2 R0 K0 ["Id"]
        2 GETUPVAL                         R3 0
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["Left"]
        3 GETTABLEKS                       R4 R0 K0 ["Left"]
        5 GETTABLEKS                       R4 R4 K1 ["SortIndex"]
        7 GETTABLE                         R2 R3 R4
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R4 R0 K2 ["Rows"]
       11 GETTABLEKS                       R5 R1 K2 ["Rows"]
       13 CALL                             R3 2 1
       14 LOADNIL                          R4
       15 GETUPVAL                         R5 2
       16 MOVE                             R6 R3
       17 MOVE                             R7 R2
       18 GETTABLEKS                       R8 R0 K0 ["Left"]
       20 GETTABLEKS                       R8 R8 K3 ["SortOrder"]
       22 GETTABLEKS                       R9 R0 K4 ["Locations"]
       24 CALL                             R5 4 1
       25 GETTABLEKS                       R6 R0 K5 ["SelectedRow"]
       27 JUMPIFNOT                        R6 ; [+15]
       28 GETTABLEKS                       R7 R0 K2 ["Rows"]
       30 GETTABLEKS                       R8 R0 K5 ["SelectedRow"]
       32 GETTABLE                         R6 R7 R8
       33 GETTABLEKS                       R6 R6 K6 ["Id"]
       35 GETUPVAL                         R7 3
       36 MOVE                             R8 R5
       37 NEWCLOSURE                       R9 P0
       38 CAPTURE                          VAL R6
       39 CALL                             R7 2 1
       40 JUMPIF                           R7 ; [+1]
       41 GETUPVAL                         R7 4
       42 MOVE                             R4 R7
       43 GETUPVAL                         R6 5
       44 MOVE                             R7 R0
       45 DUPTABLE                         R8 K7 [{"SelectedRow", "Rows"}]
       46 SETTABLEKS                       R4 R8 K5 ["SelectedRow"]
       48 SETTABLEKS                       R5 R8 K2 ["Rows"]
       50 CALL                             R6 2 -1
       51 RETURN                           R6 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 DUPTABLE                         R3 K2 [{[1] = False}]
        3 CALL                             R1 2 -1
        4 RETURN                           R1 -1

PROTO_8:
        0 GETTABLEKS                       R2 R0 K0 ["locations"]
        2 GETTABLEKS                       R3 R0 K1 ["Right"]
        4 GETTABLEKS                       R3 R3 K2 ["SortIndex"]
        6 JUMPIFNOT                        R3 ; [+38]
        7 GETTABLEKS                       R3 R0 K3 ["SelectedRow"]
        9 JUMPIFNOT                        R3 ; [+35]
       10 GETTABLEKS                       R4 R0 K4 ["Rows"]
       12 GETTABLEKS                       R5 R0 K3 ["SelectedRow"]
       14 GETTABLE                         R3 R4 R5
       15 GETTABLEKS                       R3 R3 K5 ["Id"]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K1 ["Right"]
       20 GETTABLEKS                       R6 R0 K1 ["Right"]
       22 GETTABLEKS                       R6 R6 K2 ["SortIndex"]
       24 GETTABLE                         R4 R5 R6
       25 GETUPVAL                         R5 1
       26 NEWTABLE                         R6 0 0
       28 GETTABLEKS                       R7 R0 K6 ["Locations"]
       30 NEWTABLE                         R8 1 0
       32 GETUPVAL                         R9 2
       33 GETTABLEKS                       R11 R0 K6 ["Locations"]
       35 GETTABLE                         R10 R11 R3
       36 MOVE                             R11 R4
       37 GETTABLEKS                       R12 R0 K1 ["Right"]
       39 GETTABLEKS                       R12 R12 K7 ["SortOrder"]
       41 CALL                             R9 3 1
       42 SETTABLE                         R9 R8 R3
       43 CALL                             R5 3 1
       44 MOVE                             R2 R5
       45 GETUPVAL                         R3 1
       46 MOVE                             R4 R0
       47 DUPTABLE                         R5 K8 [{"Locations", "SelectedRow"}]
       48 SETTABLEKS                       R2 R5 K6 ["Locations"]
       50 GETTABLEKS                       R6 R1 K3 ["SelectedRow"]
       52 SETTABLEKS                       R6 R5 K3 ["SelectedRow"]
       54 CALL                             R3 2 -1
       55 RETURN                           R3 -1

PROTO_9:
        0 LOADNIL                          R2
        1 GETUPVAL                         R3 0
        2 NEWTABLE                         R4 0 0
        4 GETTABLEKS                       R5 R0 K0 ["Locations"]
        6 GETTABLEKS                       R6 R1 K0 ["Locations"]
        8 CALL                             R3 3 1
        9 GETUPVAL                         R5 1
       10 GETTABLEKS                       R5 R5 K1 ["Left"]
       12 GETTABLEKS                       R6 R0 K1 ["Left"]
       14 GETTABLEKS                       R6 R6 K2 ["SortIndex"]
       16 GETTABLE                         R4 R5 R6
       17 GETUPVAL                         R5 2
       18 GETTABLEKS                       R6 R0 K3 ["Rows"]
       20 MOVE                             R7 R4
       21 GETTABLEKS                       R8 R0 K1 ["Left"]
       23 GETTABLEKS                       R8 R8 K4 ["SortOrder"]
       25 MOVE                             R9 R3
       26 CALL                             R5 4 1
       27 MOVE                             R2 R5
       28 GETUPVAL                         R5 0
       29 MOVE                             R6 R0
       30 DUPTABLE                         R7 K5 [{"Rows", "Locations"}]
       31 SETTABLEKS                       R2 R7 K3 ["Rows"]
       33 SETTABLEKS                       R3 R7 K0 ["Locations"]
       35 CALL                             R5 2 -1
       36 RETURN                           R5 -1

PROTO_10:
        0 GETTABLEKS                       R2 R0 K0 ["Id"]
        2 GETUPVAL                         R3 0
        3 JUMPIFEQ                         R2 R3 ; [+2]
        5 LOADB                            R1 0 +1
        6 LOADB                            R1 1
        7 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R5 R1 K0 ["TableName"]
        3 GETTABLE                         R3 R4 R5
        4 GETTABLEKS                       R4 R1 K1 ["SortIndex"]
        6 GETTABLE                         R2 R3 R4
        7 GETTABLEKS                       R3 R0 K2 ["SelectedRow"]
        9 GETTABLEKS                       R4 R0 K3 ["Rows"]
       11 GETTABLEKS                       R5 R0 K4 ["Locations"]
       13 GETTABLEKS                       R7 R0 K2 ["SelectedRow"]
       15 JUMPIFNOT                        R7 ; [+8]
       16 GETTABLEKS                       R7 R0 K3 ["Rows"]
       18 GETTABLEKS                       R8 R0 K2 ["SelectedRow"]
       20 GETTABLE                         R6 R7 R8
       21 GETTABLEKS                       R6 R6 K5 ["Id"]
       23 JUMP                             ; [+1]
       24 LOADNIL                          R6
       25 GETTABLEKS                       R7 R1 K0 ["TableName"]
       27 JUMPIFNOTEQKS                    R7 K6 ["Left"] ; [+21]
       29 GETUPVAL                         R7 1
       30 GETTABLEKS                       R8 R0 K3 ["Rows"]
       32 MOVE                             R9 R2
       33 GETTABLEKS                       R10 R1 K7 ["SortOrder"]
       35 MOVE                             R11 R5
       36 CALL                             R7 4 1
       37 MOVE                             R4 R7
       38 GETTABLEKS                       R7 R0 K2 ["SelectedRow"]
       40 JUMPIFNOT                        R7 ; [+8]
       41 GETUPVAL                         R7 2
       42 MOVE                             R8 R4
       43 NEWCLOSURE                       R9 P0
       44 CAPTURE                          VAL R6
       45 CALL                             R7 2 1
       46 MOVE                             R3 R7
       47 JUMPIF                           R3 ; [+1]
       48 GETUPVAL                         R3 3
       49 GETTABLEKS                       R7 R1 K0 ["TableName"]
       51 JUMPIFNOTEQKS                    R7 K8 ["Right"] ; [+20]
       53 JUMPIFNOT                        R6 ; [+18]
       54 GETUPVAL                         R7 4
       55 NEWTABLE                         R8 0 0
       57 GETTABLEKS                       R9 R0 K4 ["Locations"]
       59 NEWTABLE                         R10 1 0
       61 GETUPVAL                         R11 1
       62 GETTABLEKS                       R13 R0 K4 ["Locations"]
       64 GETTABLE                         R12 R13 R6
       65 MOVE                             R13 R2
       66 GETTABLEKS                       R14 R1 K7 ["SortOrder"]
       68 CALL                             R11 3 1
       69 SETTABLE                         R11 R10 R6
       70 CALL                             R7 3 1
       71 MOVE                             R5 R7
       72 GETUPVAL                         R7 4
       73 MOVE                             R8 R0
       74 NEWTABLE                         R9 4 0
       76 SETTABLEKS                       R3 R9 K2 ["SelectedRow"]
       78 SETTABLEKS                       R4 R9 K3 ["Rows"]
       80 SETTABLEKS                       R5 R9 K4 ["Locations"]
       82 GETTABLEKS                       R10 R1 K0 ["TableName"]
       84 DUPTABLE                         R11 K9 [{"SortIndex", "SortOrder"}]
       85 GETTABLEKS                       R12 R1 K1 ["SortIndex"]
       87 SETTABLEKS                       R12 R11 K1 ["SortIndex"]
       89 GETTABLEKS                       R12 R1 K7 ["SortOrder"]
       91 SETTABLEKS                       R12 R11 K7 ["SortOrder"]
       93 SETTABLE                         R11 R9 R10
       94 CALL                             R7 2 -1
       95 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Rodux"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETTABLEKS                       R3 R2 K8 ["Dash"]
       25 GETTABLEKS                       R4 R3 K9 ["join"]
       27 GETTABLEKS                       R5 R3 K10 ["findIndex"]
       29 GETTABLEKS                       R6 R3 K11 ["None"]
       31 GETIMPORT                        R7 K14 [table.sort]
       33 GETTABLEKS                       R8 R0 K15 ["Src"]
       35 GETTABLEKS                       R8 R8 K16 ["Actions"]
       37 GETIMPORT                        R9 K4 [require]
       39 GETTABLEKS                       R10 R8 K17 ["SetDialog"]
       41 CALL                             R9 1 1
       42 GETIMPORT                        R10 K4 [require]
       44 GETTABLEKS                       R11 R8 K18 ["SelectRow"]
       46 CALL                             R10 1 1
       47 GETIMPORT                        R11 K4 [require]
       49 GETTABLEKS                       R12 R8 K19 ["Unpause"]
       51 CALL                             R11 1 1
       52 GETIMPORT                        R12 K4 [require]
       54 GETTABLEKS                       R13 R8 K20 ["UpdateRows"]
       56 CALL                             R12 1 1
       57 GETIMPORT                        R13 K4 [require]
       59 GETTABLEKS                       R14 R8 K21 ["UpdateLocations"]
       61 CALL                             R13 1 1
       62 GETIMPORT                        R14 K4 [require]
       64 GETTABLEKS                       R15 R8 K22 ["SortTable"]
       66 CALL                             R14 1 1
       67 DUPTABLE                         R15 K25 [{"Left", "Right"}]
       68 NEWTABLE                         R16 0 5
       70 LOADK                            R17 K26 ["OK"]
       71 LOADK                            R18 K27 ["Id"]
       72 LOADK                            R19 K28 ["Name"]
       73 LOADK                            R20 K29 ["Time"]
       74 LOADK                            R21 K30 ["Creator"]
       75 SETLIST                          R16 R17 5 [1]
       77 SETTABLEKS                       R16 R15 K23 ["Left"]
       79 NEWTABLE                         R16 0 2
       81 LOADK                            R17 K31 ["Instance"]
       82 LOADK                            R18 K32 ["Path"]
       83 SETLIST                          R16 R17 2 [1]
       85 SETTABLEKS                       R16 R15 K24 ["Right"]
       87 DUPCLOSURE                       R16 K33 [PROTO_0]
       88 DUPCLOSURE                       R17 K34 [PROTO_2]
       89 CAPTURE                          VAL R4
       90 CAPTURE                          VAL R7
       91 DUPCLOSURE                       R18 K35 [PROTO_3]
       92 GETTABLEKS                       R19 R1 K36 ["createReducer"]
       94 DUPTABLE                         R20 K44 [{["Dialog"] = False, ["Paused"] = True, ["Rows"], ["SelectedRow"] = , ["Left"], ["Right"]}]
       95 NEWTABLE                         R21 0 0
       97 SETTABLEKS                       R21 R20 K41 ["Rows"]
       99 DUPTABLE                         R21 K48 [{["SortIndex"] = 1, ["SortOrder"]}]
      100 GETIMPORT                        R22 K52 [Enum.SortDirection.Descending]
      102 SETTABLEKS                       R22 R21 K47 ["SortOrder"]
      104 SETTABLEKS                       R21 R20 K23 ["Left"]
      106 NEWTABLE                         R21 0 0
      108 SETTABLEKS                       R21 R20 K24 ["Right"]
      110 NEWTABLE                         R21 8 0
      112 GETTABLEKS                       R22 R9 K53 ["name"]
      114 DUPCLOSURE                       R23 K54 [PROTO_4]
      115 CAPTURE                          VAL R4
      116 SETTABLE                         R23 R21 R22
      117 GETTABLEKS                       R22 R12 K53 ["name"]
      119 DUPCLOSURE                       R23 K55 [PROTO_6]
      120 CAPTURE                          VAL R15
      121 CAPTURE                          VAL R18
      122 CAPTURE                          VAL R17
      123 CAPTURE                          VAL R5
      124 CAPTURE                          VAL R6
      125 CAPTURE                          VAL R4
      126 SETTABLE                         R23 R21 R22
      127 GETTABLEKS                       R22 R11 K53 ["name"]
      129 DUPCLOSURE                       R23 K56 [PROTO_7]
      130 CAPTURE                          VAL R4
      131 SETTABLE                         R23 R21 R22
      132 GETTABLEKS                       R22 R10 K53 ["name"]
      134 DUPCLOSURE                       R23 K57 [PROTO_8]
      135 CAPTURE                          VAL R15
      136 CAPTURE                          VAL R4
      137 CAPTURE                          VAL R17
      138 SETTABLE                         R23 R21 R22
      139 GETTABLEKS                       R22 R13 K53 ["name"]
      141 DUPCLOSURE                       R23 K58 [PROTO_9]
      142 CAPTURE                          VAL R4
      143 CAPTURE                          VAL R15
      144 CAPTURE                          VAL R17
      145 SETTABLE                         R23 R21 R22
      146 GETTABLEKS                       R22 R14 K53 ["name"]
      148 DUPCLOSURE                       R23 K59 [PROTO_11]
      149 CAPTURE                          VAL R15
      150 CAPTURE                          VAL R17
      151 CAPTURE                          VAL R5
      152 CAPTURE                          VAL R6
      153 CAPTURE                          VAL R4
      154 SETTABLE                         R23 R21 R22
      155 CALL                             R19 2 -1
      156 RETURN                           R19 -1
