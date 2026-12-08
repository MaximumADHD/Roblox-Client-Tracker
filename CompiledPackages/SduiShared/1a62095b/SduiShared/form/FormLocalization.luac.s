PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+6]
        4 LOADK                            R3 K0 ["{"]
        5 MOVE                             R4 R0
        6 LOADK                            R5 K1 ["}"]
        7 CONCAT                           R2 R3 R5
        8 RETURN                           R2 1
        9 FASTCALL1                        TOSTRING R1 ; [+3]
       10 MOVE                             R3 R1
       11 GETIMPORT                        R2 K3 [tostring]
       13 CALL                             R2 1 1
       14 RETURN                           R2 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["fallback"]
        2 JUMPIF                           R2 ; [+8]
        3 LOADK                            R2 K1 ["%*.%*"]
        4 GETTABLEKS                       R4 R0 K2 ["namespace"]
        6 GETTABLEKS                       R5 R0 K3 ["key"]
        8 NAMECALL                         R2 R2 K4 ["format"]
       10 CALL                             R2 3 1
       11 JUMPIFNOTEQKNIL                  R1 ; [+2]
       13 RETURN                           R2 1
       14 LOADK                            R5 K5 ["{([%w_]+)}"]
       15 NEWCLOSURE                       R6 P0
       16 CAPTURE                          VAL R1
       17 NAMECALL                         R3 R2 K6 ["gsub"]
       19 CALL                             R3 3 1
       20 RETURN                           R3 1

PROTO_2:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [type]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+20]
        8 LOADB                            R1 0
        9 GETTABLEKS                       R3 R0 K3 ["namespace"]
       11 FASTCALL1                        TYPE R3 ; [+2]
       12 GETIMPORT                        R2 K1 [type]
       14 CALL                             R2 1 1
       15 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+11]
       17 GETTABLEKS                       R3 R0 K5 ["key"]
       19 FASTCALL1                        TYPE R3 ; [+2]
       20 GETIMPORT                        R2 K1 [type]
       22 CALL                             R2 1 1
       23 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       25 LOADB                            R1 0 +1
       26 LOADB                            R1 1
       27 RETURN                           R1 1

PROTO_3:
        0 LOADB                            R4 0
        1 FASTCALL1                        TYPE R1 ; [+3]
        2 MOVE                             R6 R1
        3 GETIMPORT                        R5 K1 [type]
        5 CALL                             R5 1 1
        6 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+20]
        8 LOADB                            R4 0
        9 GETTABLEKS                       R6 R1 K3 ["namespace"]
       11 FASTCALL1                        TYPE R6 ; [+2]
       12 GETIMPORT                        R5 K1 [type]
       14 CALL                             R5 1 1
       15 JUMPIFNOTEQKS                    R5 K4 ["string"] ; [+11]
       17 GETTABLEKS                       R6 R1 K5 ["key"]
       19 FASTCALL1                        TYPE R6 ; [+2]
       20 GETIMPORT                        R5 K1 [type]
       22 CALL                             R5 1 1
       23 JUMPIFEQKS                       R5 K4 ["string"] ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 JUMPIFNOT                        R4 ; [+8]
       28 MOVE                             R3 R0
       29 MOVE                             R4 R1
       30 MOVE                             R5 R2
       31 JUMPIF                           R5 ; [+2]
       32 GETTABLEKS                       R5 R1 K6 ["args"]
       34 CALL                             R3 2 1
       35 RETURN                           R3 1
       36 MOVE                             R3 R1
       37 RETURN                           R3 1

PROTO_4:
        0 FASTCALL1                        TYPE R1 ; [+3]
        1 MOVE                             R3 R1
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+4]
        7 NEWTABLE                         R2 0 0
        9 RETURN                           R2 1
       10 NEWTABLE                         R2 0 0
       12 LOADN                            R5 1
       13 LENGTH                           R3 R1
       14 LOADN                            R4 1
       15 FORNPREP                         R3
       16 GETTABLE                         R6 R1 R5
       17 FASTCALL1                        TYPE R6 ; [+3]
       18 MOVE                             R8 R6
       19 GETIMPORT                        R7 K1 [type]
       21 CALL                             R7 1 1
       22 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+214]
       24 GETIMPORT                        R7 K4 [table.clone]
       26 MOVE                             R8 R6
       27 CALL                             R7 1 1
       28 GETTABLEKS                       R9 R6 K5 ["label"]
       30 GETTABLEKS                       R10 R6 K6 ["labelArgs"]
       32 LOADB                            R11 0
       33 FASTCALL1                        TYPE R9 ; [+3]
       34 MOVE                             R13 R9
       35 GETIMPORT                        R12 K1 [type]
       37 CALL                             R12 1 1
       38 JUMPIFNOTEQKS                    R12 K2 ["table"] ; [+20]
       40 LOADB                            R11 0
       41 GETTABLEKS                       R13 R9 K7 ["namespace"]
       43 FASTCALL1                        TYPE R13 ; [+2]
       44 GETIMPORT                        R12 K1 [type]
       46 CALL                             R12 1 1
       47 JUMPIFNOTEQKS                    R12 K8 ["string"] ; [+11]
       49 GETTABLEKS                       R13 R9 K9 ["key"]
       51 FASTCALL1                        TYPE R13 ; [+2]
       52 GETIMPORT                        R12 K1 [type]
       54 CALL                             R12 1 1
       55 JUMPIFEQKS                       R12 K8 ["string"] ; [+2]
       57 LOADB                            R11 0 +1
       58 LOADB                            R11 1
       59 JUMPIFNOT                        R11 ; [+9]
       60 MOVE                             R11 R0
       61 MOVE                             R12 R9
       62 MOVE                             R13 R10
       63 JUMPIF                           R13 ; [+2]
       64 GETTABLEKS                       R13 R9 K10 ["args"]
       66 CALL                             R11 2 1
       67 MOVE                             R8 R11
       68 JUMP                             ; [+1]
       69 MOVE                             R8 R9
       70 SETTABLEKS                       R8 R7 K5 ["label"]
       72 GETTABLEKS                       R9 R6 K11 ["text"]
       74 GETTABLEKS                       R10 R6 K12 ["textArgs"]
       76 LOADB                            R11 0
       77 FASTCALL1                        TYPE R9 ; [+3]
       78 MOVE                             R13 R9
       79 GETIMPORT                        R12 K1 [type]
       81 CALL                             R12 1 1
       82 JUMPIFNOTEQKS                    R12 K2 ["table"] ; [+20]
       84 LOADB                            R11 0
       85 GETTABLEKS                       R13 R9 K7 ["namespace"]
       87 FASTCALL1                        TYPE R13 ; [+2]
       88 GETIMPORT                        R12 K1 [type]
       90 CALL                             R12 1 1
       91 JUMPIFNOTEQKS                    R12 K8 ["string"] ; [+11]
       93 GETTABLEKS                       R13 R9 K9 ["key"]
       95 FASTCALL1                        TYPE R13 ; [+2]
       96 GETIMPORT                        R12 K1 [type]
       98 CALL                             R12 1 1
       99 JUMPIFEQKS                       R12 K8 ["string"] ; [+2]
      101 LOADB                            R11 0 +1
      102 LOADB                            R11 1
      103 JUMPIFNOT                        R11 ; [+9]
      104 MOVE                             R11 R0
      105 MOVE                             R12 R9
      106 MOVE                             R13 R10
      107 JUMPIF                           R13 ; [+2]
      108 GETTABLEKS                       R13 R9 K10 ["args"]
      110 CALL                             R11 2 1
      111 MOVE                             R8 R11
      112 JUMP                             ; [+1]
      113 MOVE                             R8 R9
      114 SETTABLEKS                       R8 R7 K11 ["text"]
      116 GETTABLEKS                       R9 R6 K13 ["description"]
      118 GETTABLEKS                       R10 R6 K14 ["descriptionArgs"]
      120 LOADB                            R11 0
      121 FASTCALL1                        TYPE R9 ; [+3]
      122 MOVE                             R13 R9
      123 GETIMPORT                        R12 K1 [type]
      125 CALL                             R12 1 1
      126 JUMPIFNOTEQKS                    R12 K2 ["table"] ; [+20]
      128 LOADB                            R11 0
      129 GETTABLEKS                       R13 R9 K7 ["namespace"]
      131 FASTCALL1                        TYPE R13 ; [+2]
      132 GETIMPORT                        R12 K1 [type]
      134 CALL                             R12 1 1
      135 JUMPIFNOTEQKS                    R12 K8 ["string"] ; [+11]
      137 GETTABLEKS                       R13 R9 K9 ["key"]
      139 FASTCALL1                        TYPE R13 ; [+2]
      140 GETIMPORT                        R12 K1 [type]
      142 CALL                             R12 1 1
      143 JUMPIFEQKS                       R12 K8 ["string"] ; [+2]
      145 LOADB                            R11 0 +1
      146 LOADB                            R11 1
      147 JUMPIFNOT                        R11 ; [+9]
      148 MOVE                             R11 R0
      149 MOVE                             R12 R9
      150 MOVE                             R13 R10
      151 JUMPIF                           R13 ; [+2]
      152 GETTABLEKS                       R13 R9 K10 ["args"]
      154 CALL                             R11 2 1
      155 MOVE                             R8 R11
      156 JUMP                             ; [+1]
      157 MOVE                             R8 R9
      158 GETTABLEKS                       R10 R6 K15 ["hint"]
      160 GETTABLEKS                       R11 R6 K16 ["hintArgs"]
      162 LOADB                            R12 0
      163 FASTCALL1                        TYPE R10 ; [+3]
      164 MOVE                             R14 R10
      165 GETIMPORT                        R13 K1 [type]
      167 CALL                             R13 1 1
      168 JUMPIFNOTEQKS                    R13 K2 ["table"] ; [+20]
      170 LOADB                            R12 0
      171 GETTABLEKS                       R14 R10 K7 ["namespace"]
      173 FASTCALL1                        TYPE R14 ; [+2]
      174 GETIMPORT                        R13 K1 [type]
      176 CALL                             R13 1 1
      177 JUMPIFNOTEQKS                    R13 K8 ["string"] ; [+11]
      179 GETTABLEKS                       R14 R10 K9 ["key"]
      181 FASTCALL1                        TYPE R14 ; [+2]
      182 GETIMPORT                        R13 K1 [type]
      184 CALL                             R13 1 1
      185 JUMPIFEQKS                       R13 K8 ["string"] ; [+2]
      187 LOADB                            R12 0 +1
      188 LOADB                            R12 1
      189 JUMPIFNOT                        R12 ; [+9]
      190 MOVE                             R12 R0
      191 MOVE                             R13 R10
      192 MOVE                             R14 R11
      193 JUMPIF                           R14 ; [+2]
      194 GETTABLEKS                       R14 R10 K10 ["args"]
      196 CALL                             R12 2 1
      197 MOVE                             R9 R12
      198 JUMP                             ; [+1]
      199 MOVE                             R9 R10
      200 SETTABLEKS                       R8 R7 K13 ["description"]
      202 FASTCALL1                        TYPE R8 ; [+3]
      203 MOVE                             R12 R8
      204 GETIMPORT                        R11 K1 [type]
      206 CALL                             R11 1 1
      207 JUMPIFNOTEQKS                    R11 K8 ["string"] ; [+19]
      209 JUMPIFEQKS                       R8 K17 [""] ; [+17]
      211 FASTCALL1                        TYPE R9 ; [+3]
      212 MOVE                             R12 R9
      213 GETIMPORT                        R11 K1 [type]
      215 CALL                             R11 1 1
      216 JUMPIFNOTEQKS                    R11 K8 ["string"] ; [+10]
      218 JUMPIFEQKS                       R9 K17 [""] ; [+8]
      220 LOADK                            R10 K18 ["%*\n%*"]
      221 MOVE                             R12 R8
      222 MOVE                             R13 R9
      223 NAMECALL                         R10 R10 K19 ["format"]
      225 CALL                             R10 3 1
      226 JUMP                             ; [+1]
      227 MOVE                             R10 R9
      228 SETTABLEKS                       R10 R7 K15 ["hint"]
      230 FASTCALL2                        TABLE_INSERT R2 R7 ; [+5]
      232 MOVE                             R11 R2
      233 MOVE                             R12 R7
      234 GETIMPORT                        R10 K21 [table.insert]
      236 CALL                             R10 2 0
      237 FORNLOOP                         R3
      238 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SduiShared"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Blox"]
       13 CALL                             R1 1 1
       14 DUPCLOSURE                       R2 K8 [PROTO_1]
       15 DUPCLOSURE                       R3 K9 [PROTO_2]
       16 DUPCLOSURE                       R4 K10 [PROTO_3]
       17 DUPCLOSURE                       R5 K11 [PROTO_4]
       18 GETTABLEKS                       R6 R1 K12 ["createProvider"]
       20 LOADNIL                          R7
       21 CALL                             R6 1 1
       22 DUPTABLE                         R7 K17 [{"Context", "fallback", "resolve", "resolveOptions"}]
       23 SETTABLEKS                       R6 R7 K13 ["Context"]
       25 SETTABLEKS                       R2 R7 K14 ["fallback"]
       27 SETTABLEKS                       R4 R7 K15 ["resolve"]
       29 SETTABLEKS                       R5 R7 K16 ["resolveOptions"]
       31 RETURN                           R7 1
