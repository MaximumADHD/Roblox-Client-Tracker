PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 LOADNIL                          R0
        5 SETUPVAL                         R0 0
        6 GETUPVAL                         R0 1
        7 JUMPIFNOT                        R0 ; [+11]
        8 GETUPVAL                         R0 1
        9 LOADNIL                          R1
       10 LOADNIL                          R2
       11 FORGPREP                         R0
       12 NAMECALL                         R5 R4 K0 ["Destroy"]
       14 CALL                             R5 1 0
       15 FORGLOOP                         R0 2 ; [-4]
       17 LOADNIL                          R0
       18 SETUPVAL                         R0 1
       19 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["dispose"]
        2 JUMPIFNOT                        R1 ; [+3]
        3 GETTABLEKS                       R1 R0 K0 ["dispose"]
        5 CALL                             R1 0 0
        6 GETTABLEKS                       R1 R0 K1 ["instances"]
        8 JUMPIFNOT                        R1 ; [+10]
        9 GETTABLEKS                       R1 R0 K1 ["instances"]
       11 LOADNIL                          R2
       12 LOADNIL                          R3
       13 FORGPREP                         R1
       14 NAMECALL                         R6 R5 K2 ["Destroy"]
       16 CALL                             R6 1 0
       17 FORGLOOP                         R1 2 ; [-4]
       19 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETTABLEKS                       R5 R4 K0 ["dispose"]
        6 JUMPIFNOT                        R5 ; [+3]
        7 GETTABLEKS                       R5 R4 K0 ["dispose"]
        9 CALL                             R5 0 0
       10 GETTABLEKS                       R5 R4 K1 ["instances"]
       12 JUMPIFNOT                        R5 ; [+10]
       13 GETTABLEKS                       R5 R4 K1 ["instances"]
       15 LOADNIL                          R6
       16 LOADNIL                          R7
       17 FORGPREP                         R5
       18 NAMECALL                         R10 R9 K2 ["Destroy"]
       20 CALL                             R10 1 0
       21 FORGLOOP                         R5 2 ; [-4]
       23 FORGLOOP                         R0 2 ; [-20]
       25 GETIMPORT                        R0 K5 [table.clear]
       27 GETUPVAL                         R1 0
       28 CALL                             R0 1 0
       29 LOADN                            R0 0
       30 SETUPVAL                         R0 1
       31 GETUPVAL                         R0 2
       32 JUMPIFNOT                        R0 ; [+4]
       33 GETUPVAL                         R0 2
       34 CALL                             R0 0 0
       35 LOADNIL                          R0
       36 SETUPVAL                         R0 2
       37 GETUPVAL                         R0 3
       38 JUMPIFNOT                        R0 ; [+11]
       39 GETUPVAL                         R0 3
       40 LOADNIL                          R1
       41 LOADNIL                          R2
       42 FORGPREP                         R0
       43 NAMECALL                         R5 R4 K2 ["Destroy"]
       45 CALL                             R5 1 0
       46 FORGLOOP                         R0 2 ; [-4]
       48 LOADNIL                          R0
       49 SETUPVAL                         R0 3
       50 RETURN                           R0 0

PROTO_3:
        0 LOADN                            R2 64
        1 JUMPIFLT                         R0 R2 ; [+3]
        3 JUMPIFNOTLT                      R0 R1 ; [+3]
        5 LOADB                            R2 0
        6 RETURN                           R2 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["parent"]
       10 GETTABLEKS                       R3 R2 K1 ["Parent"]
       12 JUMPIFNOTEQKNIL                  R3 ; [+3]
       14 LOADB                            R4 0
       15 RETURN                           R4 1
       16 LOADK                            R6 K2 ["ScrollingFrame"]
       17 NAMECALL                         R4 R2 K3 ["IsA"]
       19 CALL                             R4 2 1
       20 JUMPIFNOT                        R4 ; [+3]
       21 GETTABLEKS                       R4 R2 K4 ["CanvasPosition"]
       23 SETUPVAL                         R4 1
       24 SETUPVAL                         R3 2
       25 LOADNIL                          R4
       26 SETTABLEKS                       R4 R2 K1 ["Parent"]
       28 LOADB                            R4 1
       29 RETURN                           R4 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 LOADNIL                          R1
        5 SETUPVAL                         R1 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["parent"]
        9 SETTABLEKS                       R0 R1 K1 ["Parent"]
       11 GETUPVAL                         R2 2
       12 JUMPIFNOT                        R2 ; [+4]
       13 LOADNIL                          R3
       14 SETUPVAL                         R3 2
       15 SETTABLEKS                       R2 R1 K2 ["CanvasPosition"]
       17 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R0 R3
        2 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 GETTABLE                         R2 R0 R1
        4 MOVE                             R3 R1
        5 RETURN                           R2 2

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 GETUPVAL                         R6 1
        5 JUMPIFNOT                        R6 ; [+3]
        6 GETUPVAL                         R6 1
        7 GETTABLE                         R5 R4 R6
        8 JUMP                             ; [+8]
        9 GETUPVAL                         R6 2
       10 JUMPIFNOT                        R6 ; [+5]
       11 GETUPVAL                         R5 2
       12 MOVE                             R6 R4
       13 MOVE                             R7 R3
       14 CALL                             R5 2 1
       15 JUMP                             ; [+1]
       16 MOVE                             R5 R3
       17 GETUPVAL                         R7 3
       18 GETTABLE                         R6 R7 R5
       19 JUMPIFNOT                        R6 ; [+3]
       20 GETTABLEKS                       R7 R6 K0 ["itemCursor"]
       22 JUMP                             ; [+1]
       23 LOADNIL                          R7
       24 JUMPIF                           R7 ; [+14]
       25 GETUPVAL                         R8 4
       26 JUMPIFNOT                        R8 ; [+11]
       27 GETUPVAL                         R8 2
       28 JUMPIFNOT                        R8 ; [+6]
       29 GETUPVAL                         R8 5
       30 NEWCLOSURE                       R9 P0
       31 CAPTURE                          UPVAL U6
       32 CAPTURE                          VAL R5
       33 GETTABLE                         R7 R8 R9
       34 JUMP                             ; [+4]
       35 GETUPVAL                         R8 5
       36 GETTABLE                         R7 R8 R3
       37 JUMP                             ; [+1]
       38 MOVE                             R7 R4
       39 JUMPIFNOT                        R6 ; [+3]
       40 GETTABLEKS                       R8 R6 K1 ["indexCursor"]
       42 JUMP                             ; [+1]
       43 LOADNIL                          R8
       44 JUMPIFNOT                        R6 ; [+3]
       45 GETTABLEKS                       R9 R6 K2 ["setIndex"]
       47 JUMP                             ; [+1]
       48 LOADNIL                          R9
       49 JUMPIF                           R8 ; [+15]
       50 GETUPVAL                         R10 7
       51 JUMPIF                           R10 ; [+12]
       52 GETUPVAL                         R10 2
       53 JUMPIFNOT                        R10 ; [+10]
       54 GETUPVAL                         R10 8
       55 JUMPIF                           R10 ; [+8]
       56 GETUPVAL                         R10 9
       57 GETTABLEKS                       R10 R10 K3 ["createInternalSource"]
       59 MOVE                             R11 R3
       60 CALL                             R10 1 2
       61 MOVE                             R8 R10
       62 MOVE                             R9 R11
       63 JUMP                             ; [+1]
       64 MOVE                             R8 R3
       65 JUMPIF                           R6 ; [+40]
       66 NEWTABLE                         R10 0 0
       68 GETUPVAL                         R13 10
       69 GETTABLEKS                       R13 R13 K5 ["childOrder"]
       71 ADD                              R12 R13 R3
       72 SUBK                             R11 R12 K4 [1]
       73 GETUPVAL                         R12 11
       74 MOVE                             R13 R8
       75 MOVE                             R14 R7
       76 GETUPVAL                         R15 10
       77 GETTABLEKS                       R15 R15 K6 ["parent"]
       79 MOVE                             R16 R11
       80 MOVE                             R17 R10
       81 CALL                             R12 5 3
       82 GETUPVAL                         R15 3
       83 DUPTABLE                         R16 K12 [{"version", "dispose", "instances", "itemCursor", "indexCursor", "setIndex", "index", "hydrate"}]
       84 GETUPVAL                         R17 12
       85 SETTABLEKS                       R17 R16 K7 ["version"]
       87 SETTABLEKS                       R12 R16 K8 ["dispose"]
       89 SETTABLEKS                       R13 R16 K9 ["instances"]
       91 SETTABLEKS                       R7 R16 K0 ["itemCursor"]
       93 SETTABLEKS                       R8 R16 K1 ["indexCursor"]
       95 SETTABLEKS                       R9 R16 K2 ["setIndex"]
       97 SETTABLEKS                       R3 R16 K10 ["index"]
       99 SETTABLEKS                       R14 R16 K11 ["hydrate"]
      101 SETTABLE                         R16 R15 R5
      102 GETUPVAL                         R15 13
      103 ADDK                             R15 R15 K4 [1]
      104 SETUPVAL                         R15 13
      105 JUMP                             ; [+56]
      106 GETUPVAL                         R10 12
      107 SETTABLEKS                       R10 R6 K7 ["version"]
      109 GETTABLEKS                       R11 R6 K10 ["index"]
      111 JUMPIFNOTEQ                      R11 R3 ; [+2]
      113 LOADB                            R10 0 +1
      114 LOADB                            R10 1
      115 SETTABLEKS                       R3 R6 K10 ["index"]
      117 JUMPIFNOT                        R10 ; [+17]
      118 GETUPVAL                         R11 8
      119 JUMPIFNOT                        R11 ; [+6]
      120 GETTABLEKS                       R12 R6 K9 ["instances"]
      122 GETTABLEN                        R11 R12 1
      123 SETTABLEKS                       R3 R11 K13 ["LayoutOrder"]
      125 JUMP                             ; [+9]
      126 GETTABLEKS                       R11 R6 K2 ["setIndex"]
      128 JUMPIFNOT                        R11 ; [+6]
      129 GETTABLEKS                       R11 R6 K2 ["setIndex"]
      131 MOVE                             R12 R3
      132 CALL                             R11 1 0
      133 LOADB                            R11 1
      134 SETUPVAL                         R11 14
      135 GETTABLEKS                       R11 R6 K11 ["hydrate"]
      137 JUMPIFNOT                        R11 ; [+24]
      138 GETUPVAL                         R11 15
      139 JUMPIFEQKB                       R11 TRUE ; [+16]
      141 GETUPVAL                         R12 15
      142 FASTCALL1                        TYPE R12 ; [+2]
      143 GETIMPORT                        R11 K15 [type]
      145 CALL                             R11 1 1
      146 JUMPIFNOTEQKS                    R11 K16 ["table"] ; [+4]
      148 GETUPVAL                         R12 15
      149 GETTABLE                         R11 R12 R5
      150 JUMPIF                           R11 ; [+5]
      151 GETUPVAL                         R11 16
      152 JUMPIFNOT                        R11 ; [+2]
      153 GETUPVAL                         R11 15
      154 JUMPIFNOT                        R11 ; [+1]
      155 JUMPIFNOT                        R10 ; [+6]
      156 GETTABLEKS                       R11 R6 K11 ["hydrate"]
      158 CALL                             R11 0 0
      159 LOADNIL                          R11
      160 SETTABLEKS                       R11 R6 K11 ["hydrate"]
      162 FORGLOOP                         R0 2 ; [-159]
      164 GETUPVAL                         R0 17
      165 JUMPIF                           R0 ; [+36]
      166 GETUPVAL                         R0 3
      167 LOADNIL                          R1
      168 LOADNIL                          R2
      169 FORGPREP                         R0
      170 GETTABLEKS                       R5 R4 K7 ["version"]
      172 GETUPVAL                         R6 12
      173 JUMPIFEQ                         R5 R6 ; [+26]
      175 GETTABLEKS                       R5 R4 K8 ["dispose"]
      177 JUMPIFNOT                        R5 ; [+3]
      178 GETTABLEKS                       R5 R4 K8 ["dispose"]
      180 CALL                             R5 0 0
      181 GETTABLEKS                       R5 R4 K9 ["instances"]
      183 JUMPIFNOT                        R5 ; [+10]
      184 GETTABLEKS                       R5 R4 K9 ["instances"]
      186 LOADNIL                          R6
      187 LOADNIL                          R7
      188 FORGPREP                         R5
      189 NAMECALL                         R10 R9 K17 ["Destroy"]
      191 CALL                             R10 1 0
      192 FORGLOOP                         R5 2 ; [-4]
      194 GETUPVAL                         R5 3
      195 LOADNIL                          R6
      196 SETTABLE                         R6 R5 R3
      197 GETUPVAL                         R5 13
      198 SUBK                             R5 R5 K4 [1]
      199 SETUPVAL                         R5 13
      200 FORGLOOP                         R0 2 ; [-31]
      202 RETURN                           R0 0

PROTO_8:
        0 GETIMPORT                        R1 K2 [debug.traceback]
        2 FASTCALL1                        TOSTRING R0 ; [+3]
        3 MOVE                             R3 R0
        4 GETIMPORT                        R2 K4 [tostring]
        6 CALL                             R2 1 1
        7 LOADN                            R3 2
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1

PROTO_9:
        0 LOADB                            R1 0
        1 GETUPVAL                         R3 0
        2 JUMPIFNOT                        R3 ; [+2]
        3 GETUPVAL                         R2 1
        4 JUMP                             ; [+3]
        5 GETUPVAL                         R2 1
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 GETUPVAL                         R4 2
        9 JUMPIFNOT                        R4 ; [+4]
       10 GETUPVAL                         R3 2
       11 MOVE                             R4 R0
       12 CALL                             R3 1 1
       13 JUMP                             ; [+1]
       14 LOADNIL                          R3
       15 GETUPVAL                         R5 3
       16 JUMPIFNOTEQ                      R2 R5 ; [+2]
       18 LOADB                            R4 0 +1
       19 LOADB                            R4 1
       20 SETUPVAL                         R2 3
       21 LENGTH                           R5 R2
       22 GETUPVAL                         R7 4
       23 JUMPIFEQKN                       R7 K0 [0] ; [+2]
       25 LOADB                            R6 0 +1
       26 LOADB                            R6 1
       27 GETUPVAL                         R7 5
       28 JUMPIFNOT                        R7 ; [+352]
       29 GETUPVAL                         R7 6
       30 JUMPIFNOT                        R7 ; [+54]
       31 GETUPVAL                         R7 7
       32 JUMPIFEQKNIL                     R7 ; [+52]
       34 GETUPVAL                         R7 8
       35 JUMPIFNOT                        R7 ; [+23]
       36 GETUPVAL                         R7 9
       37 JUMPIFNOT                        R7 ; [+5]
       38 GETIMPORT                        R7 K3 [table.clear]
       40 GETUPVAL                         R8 9
       41 CALL                             R7 1 0
       42 JUMP                             ; [+3]
       43 NEWTABLE                         R7 0 0
       45 SETUPVAL                         R7 9
       46 MOVE                             R7 R2
       47 LOADNIL                          R8
       48 LOADNIL                          R9
       49 FORGPREP                         R7
       50 GETUPVAL                         R13 8
       51 GETTABLE                         R12 R11 R13
       52 JUMPIFEQKNIL                     R12 ; [+3]
       54 GETUPVAL                         R13 9
       55 SETTABLE                         R10 R13 R12
       56 FORGLOOP                         R7 2 ; [-7]
       58 JUMP                             ; [+26]
       59 GETUPVAL                         R7 7
       60 JUMPIFNOT                        R7 ; [+24]
       61 GETUPVAL                         R7 9
       62 JUMPIFNOT                        R7 ; [+5]
       63 GETIMPORT                        R7 K3 [table.clear]
       65 GETUPVAL                         R8 9
       66 CALL                             R7 1 0
       67 JUMP                             ; [+3]
       68 NEWTABLE                         R7 0 0
       70 SETUPVAL                         R7 9
       71 MOVE                             R7 R2
       72 LOADNIL                          R8
       73 LOADNIL                          R9
       74 FORGPREP                         R7
       75 GETUPVAL                         R12 7
       76 MOVE                             R13 R11
       77 MOVE                             R14 R10
       78 CALL                             R12 2 1
       79 JUMPIFEQKNIL                     R12 ; [+3]
       81 GETUPVAL                         R13 9
       82 SETTABLE                         R10 R13 R12
       83 FORGLOOP                         R7 2 ; [-9]
       85 GETUPVAL                         R7 4
       86 LOADN                            R8 0
       87 JUMPIFNOTLT                      R8 R7 ; [+205]
       89 GETUPVAL                         R7 4
       90 JUMPIFNOTEQ                      R5 R7 ; [+202]
       92 LOADB                            R7 0
       93 GETUPVAL                         R8 8
       94 JUMPIFNOT                        R8 ; [+14]
       95 MOVE                             R8 R2
       96 LOADNIL                          R9
       97 LOADNIL                          R10
       98 FORGPREP                         R8
       99 GETUPVAL                         R14 10
      100 GETUPVAL                         R16 8
      101 GETTABLE                         R15 R12 R16
      102 GETTABLE                         R13 R14 R15
      103 JUMPIF                           R13 ; [+2]
      104 LOADB                            R7 1
      105 JUMP                             ; [+22]
      106 FORGLOOP                         R8 2 ; [-8]
      108 JUMP                             ; [+19]
      109 MOVE                             R8 R2
      110 LOADNIL                          R9
      111 LOADNIL                          R10
      112 FORGPREP                         R8
      113 GETUPVAL                         R14 7
      114 JUMPIFNOT                        R14 ; [+5]
      115 GETUPVAL                         R13 7
      116 MOVE                             R14 R12
      117 MOVE                             R15 R11
      118 CALL                             R13 2 1
      119 JUMP                             ; [+1]
      120 MOVE                             R13 R11
      121 GETUPVAL                         R15 10
      122 GETTABLE                         R14 R15 R13
      123 JUMPIF                           R14 ; [+2]
      124 LOADB                            R7 1
      125 JUMP                             ; [+2]
      126 FORGLOOP                         R8 2 ; [-14]
      128 JUMPIF                           R7 ; [+164]
      129 JUMPIF                           R4 ; [+2]
      130 JUMPIFNOTEQKB                    R3 TRUE ; [+17]
      132 GETUPVAL                         R8 10
      133 LOADNIL                          R9
      134 LOADNIL                          R10
      135 FORGPREP                         R8
      136 GETTABLEKS                       R13 R12 K4 ["hydrate"]
      138 JUMPIFNOT                        R13 ; [+6]
      139 GETTABLEKS                       R13 R12 K4 ["hydrate"]
      141 CALL                             R13 0 0
      142 LOADNIL                          R13
      143 SETTABLEKS                       R13 R12 K4 ["hydrate"]
      145 FORGLOOP                         R8 2 ; [-10]
      147 JUMP                             ; [+25]
      148 FASTCALL1                        TYPE R3 ; [+3]
      149 MOVE                             R9 R3
      150 GETIMPORT                        R8 K6 [type]
      152 CALL                             R8 1 1
      153 JUMPIFNOTEQKS                    R8 K1 ["table"] ; [+19]
      155 MOVE                             R8 R3
      156 LOADNIL                          R9
      157 LOADNIL                          R10
      158 FORGPREP                         R8
      159 GETUPVAL                         R14 10
      160 GETTABLE                         R13 R14 R11
      161 JUMPIFNOT                        R13 ; [+9]
      162 GETTABLEKS                       R14 R13 K4 ["hydrate"]
      164 JUMPIFNOT                        R14 ; [+6]
      165 GETTABLEKS                       R14 R13 K4 ["hydrate"]
      167 CALL                             R14 0 0
      168 LOADNIL                          R14
      169 SETTABLEKS                       R14 R13 K4 ["hydrate"]
      171 FORGLOOP                         R8 2 ; [-13]
      173 GETUPVAL                         R8 8
      174 JUMPIFNOT                        R8 ; [+34]
      175 MOVE                             R8 R2
      176 LOADNIL                          R9
      177 LOADNIL                          R10
      178 FORGPREP                         R8
      179 GETUPVAL                         R14 10
      180 GETUPVAL                         R16 8
      181 GETTABLE                         R15 R12 R16
      182 GETTABLE                         R13 R14 R15
      183 JUMPIFNOT                        R13 ; [+22]
      184 GETTABLEKS                       R14 R13 K7 ["index"]
      186 JUMPIFEQ                         R14 R11 ; [+19]
      188 SETTABLEKS                       R11 R13 K7 ["index"]
      190 GETUPVAL                         R14 11
      191 JUMPIFNOT                        R14 ; [+6]
      192 GETTABLEKS                       R15 R13 K8 ["instances"]
      194 GETTABLEN                        R14 R15 1
      195 SETTABLEKS                       R11 R14 K9 ["LayoutOrder"]
      197 JUMP                             ; [+8]
      198 GETTABLEKS                       R14 R13 K10 ["setIndex"]
      200 JUMPIFNOT                        R14 ; [+5]
      201 GETTABLEKS                       R14 R13 K10 ["setIndex"]
      203 MOVE                             R15 R11
      204 CALL                             R14 1 0
      205 LOADB                            R1 1
      206 FORGLOOP                         R8 2 ; [-28]
      208 JUMP                             ; [+39]
      209 MOVE                             R8 R2
      210 LOADNIL                          R9
      211 LOADNIL                          R10
      212 FORGPREP                         R8
      213 GETUPVAL                         R14 7
      214 JUMPIFNOT                        R14 ; [+5]
      215 GETUPVAL                         R13 7
      216 MOVE                             R14 R12
      217 MOVE                             R15 R11
      218 CALL                             R13 2 1
      219 JUMP                             ; [+1]
      220 MOVE                             R13 R11
      221 GETUPVAL                         R15 10
      222 GETTABLE                         R14 R15 R13
      223 JUMPIFNOT                        R14 ; [+22]
      224 GETTABLEKS                       R15 R14 K7 ["index"]
      226 JUMPIFEQ                         R15 R11 ; [+19]
      228 SETTABLEKS                       R11 R14 K7 ["index"]
      230 GETUPVAL                         R15 11
      231 JUMPIFNOT                        R15 ; [+6]
      232 GETTABLEKS                       R16 R14 K8 ["instances"]
      234 GETTABLEN                        R15 R16 1
      235 SETTABLEKS                       R11 R15 K9 ["LayoutOrder"]
      237 JUMP                             ; [+8]
      238 GETTABLEKS                       R15 R14 K10 ["setIndex"]
      240 JUMPIFNOT                        R15 ; [+5]
      241 GETTABLEKS                       R15 R14 K10 ["setIndex"]
      243 MOVE                             R16 R11
      244 CALL                             R15 1 0
      245 LOADB                            R1 1
      246 FORGLOOP                         R8 2 ; [-34]
      248 GETUPVAL                         R8 12
      249 JUMPIFNOT                        R8 ; [+36]
      250 JUMPIFNOTEQKN                    R5 K0 [0] ; [+16]
      252 GETUPVAL                         R8 13
      253 JUMPIF                           R8 ; [+32]
      254 GETUPVAL                         R8 14
      255 JUMPIF                           R8 ; [+30]
      256 GETUPVAL                         R8 12
      257 GETUPVAL                         R9 15
      258 GETTABLEKS                       R9 R9 K11 ["parent"]
      260 GETUPVAL                         R10 15
      261 GETTABLEKS                       R10 R10 K12 ["childOrder"]
      263 CALL                             R8 2 2
      264 SETUPVAL                         R8 13
      265 SETUPVAL                         R9 14
      266 JUMP                             ; [+19]
      267 GETUPVAL                         R8 13
      268 JUMPIFNOT                        R8 ; [+4]
      269 GETUPVAL                         R8 13
      270 CALL                             R8 0 0
      271 LOADNIL                          R8
      272 SETUPVAL                         R8 13
      273 GETUPVAL                         R8 14
      274 JUMPIFNOT                        R8 ; [+11]
      275 GETUPVAL                         R8 14
      276 LOADNIL                          R9
      277 LOADNIL                          R10
      278 FORGPREP                         R8
      279 NAMECALL                         R13 R12 K13 ["Destroy"]
      281 CALL                             R13 1 0
      282 FORGLOOP                         R8 2 ; [-4]
      284 LOADNIL                          R8
      285 SETUPVAL                         R8 14
      286 JUMPIFNOT                        R1 ; [+4]
      287 GETUPVAL                         R8 16
      288 GETTABLEKS                       R8 R8 K14 ["flush"]
      290 CALL                             R8 0 0
      291 CLOSEUPVALS                      R1
      292 RETURN                           R0 0
      293 GETUPVAL                         R8 4
      294 JUMPIFNOTEQ                      R5 R8 ; [+3]
      296 MOVE                             R7 R5
      297 JUMP                             ; [+2]
      298 GETUPVAL                         R8 4
      299 SUB                              R7 R5 R8
      300 GETUPVAL                         R9 4
      301 LOADN                            R10 64
      302 JUMPIFLT                         R7 R10 ; [+3]
      304 JUMPIFNOTLT                      R7 R9 ; [+3]
      306 LOADB                            R8 0
      307 JUMP                             ; [+22]
      308 GETUPVAL                         R10 15
      309 GETTABLEKS                       R10 R10 K11 ["parent"]
      311 GETTABLEKS                       R11 R10 K15 ["Parent"]
      313 JUMPIFNOTEQKNIL                  R11 ; [+3]
      315 LOADB                            R8 0
      316 JUMP                             ; [+13]
      317 LOADK                            R14 K16 ["ScrollingFrame"]
      318 NAMECALL                         R12 R10 K17 ["IsA"]
      320 CALL                             R12 2 1
      321 JUMPIFNOT                        R12 ; [+3]
      322 GETTABLEKS                       R12 R10 K18 ["CanvasPosition"]
      324 SETUPVAL                         R12 17
      325 SETUPVAL                         R11 18
      326 LOADNIL                          R12
      327 SETTABLEKS                       R12 R10 K15 ["Parent"]
      329 LOADB                            R8 1
      330 GETIMPORT                        R9 K21 [os.clock]
      332 CALL                             R9 0 1
      333 NEWCLOSURE                       R11 P0
      334 CAPTURE                          VAL R2
      335 CAPTURE                          UPVAL U8
      336 CAPTURE                          UPVAL U7
      337 CAPTURE                          UPVAL U10
      338 CAPTURE                          UPVAL U6
      339 CAPTURE                          UPVAL U1
      340 CAPTURE                          UPVAL U9
      341 CAPTURE                          UPVAL U0
      342 CAPTURE                          UPVAL U11
      343 CAPTURE                          UPVAL U16
      344 CAPTURE                          UPVAL U15
      345 CAPTURE                          UPVAL U5
      346 CAPTURE                          VAL R9
      347 CAPTURE                          UPVAL U4
      348 CAPTURE                          REF R1
      349 CAPTURE                          VAL R3
      350 CAPTURE                          VAL R4
      351 CAPTURE                          VAL R6
      352 DUPCLOSURE                       R12 K22 [PROTO_8]
      353 FASTPCALL                        xpcall 2 ; [+2]
      354 GETIMPORT                        R10 K24 [xpcall]
      356 CALL                             R10 2 2
      357 JUMPIFNOT                        R8 ; [+17]
      358 GETUPVAL                         R12 18
      359 JUMPIFNOTEQKNIL                  R12 ; [+2]
      361 JUMP                             ; [+13]
      362 LOADNIL                          R13
      363 SETUPVAL                         R13 18
      364 GETUPVAL                         R13 15
      365 GETTABLEKS                       R13 R13 K11 ["parent"]
      367 SETTABLEKS                       R12 R13 K15 ["Parent"]
      369 GETUPVAL                         R14 17
      370 JUMPIFNOT                        R14 ; [+4]
      371 LOADNIL                          R15
      372 SETUPVAL                         R15 17
      373 SETTABLEKS                       R14 R13 K18 ["CanvasPosition"]
      375 JUMPIF                           R10 ; [+5]
      376 GETIMPORT                        R12 K26 [error]
      378 MOVE                             R13 R11
      379 LOADN                            R14 0
      380 CALL                             R12 2 0
      381 GETUPVAL                         R7 12
      382 JUMPIFNOT                        R7 ; [+36]
      383 JUMPIFNOTEQKN                    R5 K0 [0] ; [+16]
      385 GETUPVAL                         R7 13
      386 JUMPIF                           R7 ; [+32]
      387 GETUPVAL                         R7 14
      388 JUMPIF                           R7 ; [+30]
      389 GETUPVAL                         R7 12
      390 GETUPVAL                         R8 15
      391 GETTABLEKS                       R8 R8 K11 ["parent"]
      393 GETUPVAL                         R9 15
      394 GETTABLEKS                       R9 R9 K12 ["childOrder"]
      396 CALL                             R7 2 2
      397 SETUPVAL                         R7 13
      398 SETUPVAL                         R8 14
      399 JUMP                             ; [+19]
      400 GETUPVAL                         R7 13
      401 JUMPIFNOT                        R7 ; [+4]
      402 GETUPVAL                         R7 13
      403 CALL                             R7 0 0
      404 LOADNIL                          R7
      405 SETUPVAL                         R7 13
      406 GETUPVAL                         R7 14
      407 JUMPIFNOT                        R7 ; [+11]
      408 GETUPVAL                         R7 14
      409 LOADNIL                          R8
      410 LOADNIL                          R9
      411 FORGPREP                         R7
      412 NAMECALL                         R12 R11 K13 ["Destroy"]
      414 CALL                             R12 1 0
      415 FORGLOOP                         R7 2 ; [-4]
      417 LOADNIL                          R7
      418 SETUPVAL                         R7 14
      419 JUMPIFNOT                        R1 ; [+4]
      420 GETUPVAL                         R7 16
      421 GETTABLEKS                       R7 R7 K14 ["flush"]
      423 CALL                             R7 0 0
      424 CLOSEUPVALS                      R1
      425 RETURN                           R0 0

PROTO_10:
        0 NEWTABLE                         R4 0 0
        2 LOADN                            R5 0
        3 LOADNIL                          R6
        4 LOADNIL                          R7
        5 LOADNIL                          R8
        6 NEWCLOSURE                       R9 P0
        7 CAPTURE                          REF R7
        8 CAPTURE                          REF R8
        9 DUPCLOSURE                       R10 K0 [PROTO_1]
       10 NEWCLOSURE                       R11 P2
       11 CAPTURE                          VAL R4
       12 CAPTURE                          REF R5
       13 CAPTURE                          REF R7
       14 CAPTURE                          REF R8
       15 LOADNIL                          R12
       16 LOADNIL                          R13
       17 NEWCLOSURE                       R14 P3
       18 CAPTURE                          VAL R0
       19 CAPTURE                          REF R13
       20 CAPTURE                          REF R12
       21 NEWCLOSURE                       R15 P4
       22 CAPTURE                          REF R12
       23 CAPTURE                          VAL R0
       24 CAPTURE                          REF R13
       25 FASTCALL2                        TABLE_INSERT R2 R11 ; [+5]
       27 MOVE                             R17 R2
       28 MOVE                             R18 R11
       29 GETIMPORT                        R16 K3 [table.insert]
       31 CALL                             R16 2 0
       32 GETTABLEKS                       R16 R0 K4 ["items"]
       34 GETTABLEKS                       R17 R0 K5 ["keyBy"]
       36 FASTCALL1                        TYPE R17 ; [+3]
       37 MOVE                             R20 R17
       38 GETIMPORT                        R19 K7 [type]
       40 CALL                             R19 1 1
       41 JUMPIFNOTEQKS                    R19 K8 ["string"] ; [+3]
       43 MOVE                             R18 R17
       44 JUMP                             ; [+1]
       45 LOADNIL                          R18
       46 JUMPIFNOT                        R18 ; [+3]
       47 NEWCLOSURE                       R19 P5
       48 CAPTURE                          VAL R18
       49 JUMP                             ; [+10]
       50 FASTCALL1                        TYPE R17 ; [+3]
       51 MOVE                             R21 R17
       52 GETIMPORT                        R20 K7 [type]
       54 CALL                             R20 1 1
       55 JUMPIFNOTEQKS                    R20 K9 ["function"] ; [+3]
       57 MOVE                             R19 R17
       58 JUMP                             ; [+1]
       59 LOADNIL                          R19
       60 GETTABLEKS                       R20 R0 K10 ["each"]
       62 GETTABLEKS                       R21 R0 K11 ["none"]
       64 GETUPVAL                         R22 0
       65 GETTABLEKS                       R22 R22 K12 ["isStore"]
       67 MOVE                             R23 R16
       68 CALL                             R22 1 1
       69 LOADB                            R23 0
       70 FASTCALL1                        TYPE R16 ; [+3]
       71 MOVE                             R25 R16
       72 GETIMPORT                        R24 K7 [type]
       74 CALL                             R24 1 1
       75 JUMPIFNOTEQKS                    R24 K1 ["table"] ; [+2]
       77 NOT                              R23 R22
       78 GETTABLEKS                       R25 R0 K13 ["directIndexOrder"]
       80 JUMPIFEQKB                       R25 TRUE ; [+2]
       82 LOADB                            R24 0 +1
       83 LOADB                            R24 1
       84 GETTABLEKS                       R25 R0 K14 ["hydrateRows"]
       86 LOADNIL                          R26
       87 GETUPVAL                         R27 1
       88 MOVE                             R28 R1
       89 MOVE                             R29 R2
       90 NEWCLOSURE                       R30 P6
       91 CAPTURE                          VAL R23
       92 CAPTURE                          VAL R16
       93 CAPTURE                          VAL R25
       94 CAPTURE                          REF R26
       95 CAPTURE                          REF R5
       96 CAPTURE                          VAL R20
       97 CAPTURE                          VAL R22
       98 CAPTURE                          VAL R19
       99 CAPTURE                          VAL R18
      100 CAPTURE                          REF R6
      101 CAPTURE                          VAL R4
      102 CAPTURE                          VAL R24
      103 CAPTURE                          VAL R21
      104 CAPTURE                          REF R7
      105 CAPTURE                          REF R8
      106 CAPTURE                          VAL R0
      107 CAPTURE                          UPVAL U2
      108 CAPTURE                          REF R13
      109 CAPTURE                          REF R12
      110 LOADK                            R31 K15 ["runFor"]
      111 CALL                             R27 4 0
      112 CLOSEUPVALS                      R5
      113 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["state"]
       11 GETTABLEKS                       R2 R2 K6 ["Signals"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K7 ["runtime"]
       18 GETTABLEKS                       R3 R3 K8 ["Api"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETIMPORT                        R4 K1 [script]
       25 GETTABLEKS                       R4 R4 K2 ["Parent"]
       27 GETTABLEKS                       R4 R4 K9 ["Scope"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K10 ["scopedEffect"]
       32 DUPCLOSURE                       R5 K11 [PROTO_10]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R1
       36 RETURN                           R5 1
