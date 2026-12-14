PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["mcpServers"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 RETURN                           R4 1
        6 FORGLOOP                         R1 2 ; [-2]
        8 GETIMPORT                        R1 K2 [error]
       10 LOADK                            R2 K3 ["No MCP servers found in instructions"]
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["indicatorPath"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R1 K1 ["quickConnect"]
        7 GETTABLEKS                       R7 R7 K2 ["fileExistsAsync"]
        9 GETTABLEKS                       R8 R6 K3 ["indicator"]
       11 CALL                             R7 1 1
       12 JUMPIFNOT                        R7 ; [+6]
       13 GETTABLEKS                       R7 R6 K4 ["config"]
       15 JUMPIF                           R7 ; [+2]
       16 GETTABLEKS                       R7 R6 K3 ["indicator"]
       18 RETURN                           R7 1
       19 FORGLOOP                         R2 2 ; [-15]
       21 LOADNIL                          R2
       22 RETURN                           R2 1

PROTO_2:
        0 GETTABLEKS                       R5 R1 K0 ["data"]
        2 GETTABLEKS                       R5 R5 K1 ["kind"]
        4 JUMPIFEQKS                       R5 K2 ["toggle"] ; [+2]
        6 LOADB                            R4 0 +1
        7 LOADB                            R4 1
        8 FASTCALL2K                       ASSERT R4 K3 ; [+4]
       10 LOADK                            R5 K3 ["checkEnabledAsync called on non-toggle entry"]
       11 GETIMPORT                        R3 K5 [assert]
       13 CALL                             R3 2 0
       14 GETUPVAL                         R3 0
       15 MOVE                             R4 R1
       16 MOVE                             R5 R0
       17 CALL                             R3 2 1
       18 JUMPIF                           R3 ; [+2]
       19 LOADB                            R4 0
       20 RETURN                           R4 1
       21 GETTABLEKS                       R4 R0 K6 ["quickConnect"]
       23 GETTABLEKS                       R4 R4 K7 ["readFileAsync"]
       25 MOVE                             R5 R3
       26 CALL                             R4 1 1
       27 JUMPIFNOT                        R4 ; [+2]
       28 JUMPIFNOTEQKS                    R4 K8 [""] ; [+3]
       30 LOADB                            R5 0
       31 RETURN                           R5 1
       32 GETTABLEKS                       R6 R1 K0 ["data"]
       34 GETTABLEKS                       R6 R6 K10 ["mcpJSONEntry"]
       36 ORK                              R5 R6 K9 ["mcpServers"]
       37 GETTABLEKS                       R6 R0 K11 ["json"]
       39 GETTABLEKS                       R6 R6 K12 ["decodeAsync"]
       41 MOVE                             R7 R4
       42 CALL                             R6 1 1
       43 GETTABLEKS                       R8 R2 K9 ["mcpServers"]
       45 LOADNIL                          R9
       46 LOADNIL                          R10
       47 FORGPREP                         R8
       48 MOVE                             R7 R11
       49 JUMP                             ; [+7]
       50 FORGLOOP                         R8 2 ; [-3]
       52 GETIMPORT                        R8 K14 [error]
       54 LOADK                            R9 K15 ["No MCP servers found in instructions"]
       55 CALL                             R8 1 0
       56 LOADNIL                          R7
       57 LOADB                            R8 0
       58 FASTCALL1                        TYPE R6 ; [+3]
       59 MOVE                             R10 R6
       60 GETIMPORT                        R9 K17 [type]
       62 CALL                             R9 1 1
       63 JUMPIFNOTEQKS                    R9 K18 ["table"] ; [+15]
       65 LOADB                            R8 0
       66 GETTABLE                         R10 R6 R5
       67 FASTCALL1                        TYPE R10 ; [+2]
       68 GETIMPORT                        R9 K17 [type]
       70 CALL                             R9 1 1
       71 JUMPIFNOTEQKS                    R9 K18 ["table"] ; [+7]
       73 GETTABLE                         R10 R6 R5
       74 GETTABLE                         R9 R10 R7
       75 JUMPIFNOTEQKNIL                  R9 ; [+2]
       77 LOADB                            R8 0 +1
       78 LOADB                            R8 1
       79 RETURN                           R8 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["json"]
        3 GETTABLEKS                       R0 R0 K1 ["decodeAsync"]
        5 GETUPVAL                         R2 1
        6 ORK                              R1 R2 K2 ["{}"]
        7 CALL                             R0 1 1
        8 JUMPIF                           R0 ; [+2]
        9 NEWTABLE                         R0 0 0
       11 RETURN                           R0 1

PROTO_4:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+7]
        8 FASTCALL1                        TYPE R2 ; [+3]
        9 MOVE                             R4 R2
       10 GETIMPORT                        R3 K3 [type]
       12 CALL                             R3 1 1
       13 JUMPIFEQKS                       R3 K4 ["table"] ; [+3]
       15 NEWTABLE                         R2 0 0
       17 GETUPVAL                         R3 1
       18 JUMPIF                           R3 ; [+10]
       19 GETUPVAL                         R4 2
       20 GETTABLE                         R3 R2 R4
       21 JUMPIFNOT                        R3 ; [+5]
       22 GETUPVAL                         R5 2
       23 GETTABLE                         R4 R2 R5
       24 GETUPVAL                         R5 3
       25 GETTABLE                         R3 R4 R5
       26 JUMPIF                           R3 ; [+2]
       27 LOADNIL                          R3
       28 RETURN                           R3 1
       29 GETUPVAL                         R3 2
       30 GETUPVAL                         R5 2
       31 GETTABLE                         R4 R2 R5
       32 JUMPIF                           R4 ; [+2]
       33 NEWTABLE                         R4 0 0
       35 SETTABLE                         R4 R2 R3
       36 GETUPVAL                         R4 4
       37 GETTABLEKS                       R4 R4 K5 ["mcpServers"]
       39 GETUPVAL                         R5 3
       40 GETTABLE                         R3 R4 R5
       41 GETUPVAL                         R5 2
       42 GETTABLE                         R4 R2 R5
       43 GETUPVAL                         R5 3
       44 GETUPVAL                         R7 1
       45 JUMPIFNOT                        R7 ; [+19]
       46 DUPTABLE                         R6 K9 [{"transport", "command", "args"}]
       47 GETUPVAL                         R8 5
       48 GETTABLEKS                       R8 R8 K10 ["noTransport"]
       50 JUMPIF                           R8 ; [+2]
       51 LOADK                            R7 K11 ["stdio"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R7
       54 SETTABLEKS                       R7 R6 K6 ["transport"]
       56 GETTABLEKS                       R7 R3 K7 ["command"]
       58 SETTABLEKS                       R7 R6 K7 ["command"]
       60 GETTABLEKS                       R7 R3 K8 ["args"]
       62 SETTABLEKS                       R7 R6 K8 ["args"]
       64 JUMP                             ; [+1]
       65 LOADNIL                          R6
       66 SETTABLE                         R6 R4 R5
       67 GETUPVAL                         R4 0
       68 GETTABLEKS                       R4 R4 K12 ["json"]
       70 GETTABLEKS                       R4 R4 K13 ["encodeAsync"]
       72 MOVE                             R5 R2
       73 LOADB                            R6 1
       74 CALL                             R4 2 -1
       75 RETURN                           R4 -1

PROTO_5:
        0 GETTABLEKS                       R6 R1 K0 ["data"]
        2 GETTABLEKS                       R6 R6 K1 ["kind"]
        4 JUMPIFEQKS                       R6 K2 ["toggle"] ; [+2]
        6 LOADB                            R5 0 +1
        7 LOADB                            R5 1
        8 FASTCALL2K                       ASSERT R5 K3 ; [+4]
       10 LOADK                            R6 K3 ["setEnabledAsync called on non-toggle entry"]
       11 GETIMPORT                        R4 K5 [assert]
       13 CALL                             R4 2 0
       14 GETTABLEKS                       R4 R1 K0 ["data"]
       16 GETTABLEKS                       R6 R3 K6 ["mcpServers"]
       18 LOADNIL                          R7
       19 LOADNIL                          R8
       20 FORGPREP                         R6
       21 MOVE                             R5 R9
       22 JUMP                             ; [+7]
       23 FORGLOOP                         R6 2 ; [-3]
       25 GETIMPORT                        R6 K8 [error]
       27 LOADK                            R7 K9 ["No MCP servers found in instructions"]
       28 CALL                             R6 1 0
       29 LOADNIL                          R5
       30 GETTABLEKS                       R7 R4 K10 ["mcpJSONEntry"]
       32 ORK                              R6 R7 K6 ["mcpServers"]
       33 GETUPVAL                         R7 0
       34 MOVE                             R8 R1
       35 MOVE                             R9 R0
       36 CALL                             R7 2 1
       37 LOADK                            R10 K11 ["Attempting to enable %*, but config file could not be found"]
       38 GETTABLEKS                       R12 R1 K12 ["label"]
       40 NAMECALL                         R10 R10 K13 ["format"]
       42 CALL                             R10 2 1
       43 FASTCALL2                        ASSERT R7 R10 ; [+4]
       45 MOVE                             R9 R7
       46 GETIMPORT                        R8 K5 [assert]
       48 CALL                             R8 2 0
       49 GETTABLEKS                       R8 R0 K14 ["quickConnect"]
       51 GETTABLEKS                       R8 R8 K15 ["modifyFileAsync"]
       53 MOVE                             R9 R7
       54 NEWCLOSURE                       R10 P0
       55 CAPTURE                          VAL R0
       56 CAPTURE                          VAL R2
       57 CAPTURE                          VAL R6
       58 CAPTURE                          VAL R5
       59 CAPTURE                          VAL R3
       60 CAPTURE                          VAL R4
       61 CALL                             R8 2 0
       62 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R5 R1 K0 ["data"]
        2 GETTABLEKS                       R5 R5 K1 ["kind"]
        4 JUMPIFEQKS                       R5 K2 ["toggle"] ; [+2]
        6 LOADB                            R4 0 +1
        7 LOADB                            R4 1
        8 FASTCALL2K                       ASSERT R4 K3 ; [+4]
       10 LOADK                            R5 K3 ["checkEnabledCodex called on non-toggle entry"]
       11 GETIMPORT                        R3 K5 [assert]
       13 CALL                             R3 2 0
       14 GETUPVAL                         R3 0
       15 MOVE                             R4 R1
       16 MOVE                             R5 R0
       17 CALL                             R3 2 1
       18 LOADK                            R6 K6 ["Attempting to check if %* is enabled, but config file could not be found"]
       19 GETTABLEKS                       R8 R1 K7 ["label"]
       21 NAMECALL                         R6 R6 K8 ["format"]
       23 CALL                             R6 2 1
       24 FASTCALL2                        ASSERT R3 R6 ; [+4]
       26 MOVE                             R5 R3
       27 GETIMPORT                        R4 K5 [assert]
       29 CALL                             R4 2 0
       30 GETTABLEKS                       R4 R0 K9 ["quickConnect"]
       32 GETTABLEKS                       R4 R4 K10 ["readFileAsync"]
       34 MOVE                             R5 R3
       35 CALL                             R4 1 1
       36 JUMPIFNOT                        R4 ; [+2]
       37 JUMPIFNOTEQKS                    R4 K11 [""] ; [+3]
       39 LOADB                            R5 0
       40 RETURN                           R5 1
       41 GETTABLEKS                       R6 R2 K12 ["mcpServers"]
       43 LOADNIL                          R7
       44 LOADNIL                          R8
       45 FORGPREP                         R6
       46 MOVE                             R5 R9
       47 JUMP                             ; [+7]
       48 FORGLOOP                         R6 2 ; [-3]
       50 GETIMPORT                        R6 K14 [error]
       52 LOADK                            R7 K15 ["No MCP servers found in instructions"]
       53 CALL                             R6 1 0
       54 LOADNIL                          R5
       55 LOADK                            R9 K16 ["[mcp_servers.%*]"]
       56 MOVE                             R11 R5
       57 NAMECALL                         R9 R9 K8 ["format"]
       59 CALL                             R9 2 1
       60 LOADN                            R10 1
       61 LOADB                            R11 1
       62 NAMECALL                         R7 R4 K17 ["find"]
       64 CALL                             R7 4 1
       65 JUMPIFNOTEQKNIL                  R7 ; [+2]
       67 LOADB                            R6 0 +1
       68 LOADB                            R6 1
       69 RETURN                           R6 1

PROTO_7:
        0 ORK                              R1 R0 K0 [""]
        1 LOADK                            R3 K1 ["\r\n"]
        2 LOADK                            R4 K2 ["\n"]
        3 NAMECALL                         R1 R1 K3 ["gsub"]
        5 CALL                             R1 3 1
        6 LOADK                            R3 K4 ["\r"]
        7 LOADK                            R4 K2 ["\n"]
        8 NAMECALL                         R1 R1 K3 ["gsub"]
       10 CALL                             R1 3 1
       11 GETUPVAL                         R5 0
       12 LOADN                            R6 1
       13 LOADB                            R7 1
       14 NAMECALL                         R3 R1 K5 ["find"]
       16 CALL                             R3 4 1
       17 JUMPIFNOTEQKNIL                  R3 ; [+2]
       19 LOADB                            R2 0 +1
       20 LOADB                            R2 1
       21 GETUPVAL                         R3 1
       22 JUMPIF                           R3 ; [+73]
       23 JUMPIF                           R2 ; [+2]
       24 LOADNIL                          R3
       25 RETURN                           R3 1
       26 NEWTABLE                         R3 0 0
       28 LOADB                            R4 0
       29 MOVE                             R6 R1
       30 LOADK                            R7 K2 ["\n"]
       31 CONCAT                           R5 R6 R7
       32 LOADK                            R7 K6 ["([^\n]*)\n"]
       33 NAMECALL                         R5 R5 K7 ["gmatch"]
       35 CALL                             R5 2 3
       36 FORGPREP                         R5
       37 LOADK                            R12 K8 ["^%s*(.-)%s*$"]
       38 NAMECALL                         R10 R8 K9 ["match"]
       40 CALL                             R10 2 1
       41 GETUPVAL                         R11 0
       42 JUMPIFNOTEQ                      R10 R11 ; [+3]
       44 LOADB                            R4 1
       45 JUMP                             ; [+30]
       46 JUMPIFNOT                        R4 ; [+21]
       47 JUMPIFNOT                        R10 ; [+20]
       48 LENGTH                           R11 R10
       49 LOADN                            R12 0
       50 JUMPIFNOTLT                      R12 R11 ; [+17]
       52 LOADN                            R13 1
       53 LOADN                            R14 1
       54 NAMECALL                         R11 R10 K10 ["sub"]
       56 CALL                             R11 3 1
       57 JUMPIFNOTEQKS                    R11 K11 ["["] ; [+10]
       59 LOADB                            R4 0
       60 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       62 MOVE                             R12 R3
       63 MOVE                             R13 R8
       64 GETIMPORT                        R11 K14 [table.insert]
       66 CALL                             R11 2 0
       67 JUMP                             ; [+8]
       68 JUMPIF                           R4 ; [+7]
       69 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       71 MOVE                             R12 R3
       72 MOVE                             R13 R8
       73 GETIMPORT                        R11 K14 [table.insert]
       75 CALL                             R11 2 0
       76 FORGLOOP                         R5 1 ; [-40]
       78 GETIMPORT                        R5 K16 [table.concat]
       80 MOVE                             R6 R3
       81 LOADK                            R7 K2 ["\n"]
       82 CALL                             R5 2 1
       83 LOADK                            R7 K17 ["\n+$"]
       84 LOADK                            R8 K0 [""]
       85 NAMECALL                         R5 R5 K3 ["gsub"]
       87 CALL                             R5 3 1
       88 JUMPIFNOTEQKS                    R5 K0 [""] ; [+3]
       90 LOADK                            R6 K0 [""]
       91 RETURN                           R6 1
       92 MOVE                             R7 R5
       93 LOADK                            R8 K2 ["\n"]
       94 CONCAT                           R6 R7 R8
       95 RETURN                           R6 1
       96 JUMPIFNOT                        R2 ; [+2]
       97 LOADNIL                          R3
       98 RETURN                           R3 1
       99 GETUPVAL                         R3 2
      100 GETTABLEKS                       R3 R3 K18 ["args"]
      102 LOADK                            R4 K19 ["[]"]
      103 FASTCALL1                        TYPEOF R3 ; [+3]
      104 MOVE                             R6 R3
      105 GETIMPORT                        R5 K21 [typeof]
      107 CALL                             R5 1 1
      108 JUMPIFNOTEQKS                    R5 K12 ["table"] ; [+38]
      110 NEWTABLE                         R5 0 0
      112 MOVE                             R6 R3
      113 LOADNIL                          R7
      114 LOADNIL                          R8
      115 FORGPREP                         R6
      116 LOADK                            R14 K22 ["\""]
      117 LOADK                            R17 K23 ["\\"]
      118 LOADK                            R18 K24 ["\\\\"]
      119 NAMECALL                         R15 R10 K3 ["gsub"]
      121 CALL                             R15 3 1
      122 LOADK                            R17 K22 ["\""]
      123 LOADK                            R18 K25 ["\\\""]
      124 NAMECALL                         R15 R15 K3 ["gsub"]
      126 CALL                             R15 3 1
      127 LOADK                            R16 K22 ["\""]
      128 CONCAT                           R13 R14 R16
      129 FASTCALL2                        TABLE_INSERT R5 R13 ; [+4]
      131 MOVE                             R12 R5
      132 GETIMPORT                        R11 K14 [table.insert]
      134 CALL                             R11 2 0
      135 FORGLOOP                         R6 2 ; [-20]
      137 LOADK                            R6 K26 ["[%*]"]
      138 GETIMPORT                        R8 K16 [table.concat]
      140 MOVE                             R9 R5
      141 LOADK                            R10 K27 [", "]
      142 CALL                             R8 2 1
      143 NAMECALL                         R6 R6 K28 ["format"]
      145 CALL                             R6 2 1
      146 MOVE                             R4 R6
      147 GETUPVAL                         R5 2
      148 GETTABLEKS                       R5 R5 K29 ["command"]
      150 LOADK                            R7 K23 ["\\"]
      151 LOADK                            R8 K24 ["\\\\"]
      152 NAMECALL                         R5 R5 K3 ["gsub"]
      154 CALL                             R5 3 1
      155 LOADK                            R7 K22 ["\""]
      156 LOADK                            R8 K25 ["\\\""]
      157 NAMECALL                         R5 R5 K3 ["gsub"]
      159 CALL                             R5 3 1
      160 LOADK                            R6 K30 ["[mcp_servers.%*]\nargs = %*\ncommand = \"%*\"\n"]
      161 GETUPVAL                         R8 3
      162 MOVE                             R9 R4
      163 MOVE                             R10 R5
      164 NAMECALL                         R6 R6 K28 ["format"]
      166 CALL                             R6 4 1
      167 LOADK                            R9 K17 ["\n+$"]
      168 LOADK                            R10 K0 [""]
      169 NAMECALL                         R7 R1 K3 ["gsub"]
      171 CALL                             R7 3 1
      172 JUMPIFNOTEQKS                    R7 K0 [""] ; [+3]
      174 MOVE                             R8 R6
      175 RETURN                           R8 1
      176 LOADK                            R8 K31 ["%*\n\n%*"]
      177 MOVE                             R10 R7
      178 MOVE                             R11 R6
      179 NAMECALL                         R8 R8 K28 ["format"]
      181 CALL                             R8 3 1
      182 RETURN                           R8 1

PROTO_8:
        0 GETTABLEKS                       R6 R1 K0 ["data"]
        2 GETTABLEKS                       R6 R6 K1 ["kind"]
        4 JUMPIFEQKS                       R6 K2 ["toggle"] ; [+2]
        6 LOADB                            R5 0 +1
        7 LOADB                            R5 1
        8 FASTCALL2K                       ASSERT R5 K3 ; [+4]
       10 LOADK                            R6 K3 ["setEnabledCodex called on non-toggle entry"]
       11 GETIMPORT                        R4 K5 [assert]
       13 CALL                             R4 2 0
       14 GETTABLEKS                       R5 R3 K6 ["mcpServers"]
       16 LOADNIL                          R6
       17 LOADNIL                          R7
       18 FORGPREP                         R5
       19 MOVE                             R4 R8
       20 JUMP                             ; [+7]
       21 FORGLOOP                         R5 2 ; [-3]
       23 GETIMPORT                        R5 K8 [error]
       25 LOADK                            R6 K9 ["No MCP servers found in instructions"]
       26 CALL                             R5 1 0
       27 LOADNIL                          R4
       28 GETTABLEKS                       R6 R3 K6 ["mcpServers"]
       30 GETTABLE                         R5 R6 R4
       31 LOADK                            R6 K10 ["[mcp_servers.%*]"]
       32 MOVE                             R8 R4
       33 NAMECALL                         R6 R6 K11 ["format"]
       35 CALL                             R6 2 1
       36 GETUPVAL                         R7 0
       37 MOVE                             R8 R1
       38 MOVE                             R9 R0
       39 CALL                             R7 2 1
       40 LOADK                            R10 K12 ["Attempting to enable %*, but config file could not be found"]
       41 GETTABLEKS                       R12 R1 K13 ["label"]
       43 NAMECALL                         R10 R10 K11 ["format"]
       45 CALL                             R10 2 1
       46 FASTCALL2                        ASSERT R7 R10 ; [+4]
       48 MOVE                             R9 R7
       49 GETIMPORT                        R8 K5 [assert]
       51 CALL                             R8 2 0
       52 GETTABLEKS                       R8 R0 K14 ["quickConnect"]
       54 GETTABLEKS                       R8 R8 K15 ["modifyFileAsync"]
       56 MOVE                             R9 R7
       57 NEWCLOSURE                       R10 P0
       58 CAPTURE                          VAL R6
       59 CAPTURE                          VAL R2
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R4
       62 CALL                             R8 2 0
       63 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R2 R0 K0 ["mcpServers"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 MOVE                             R1 R5
        6 JUMP                             ; [+7]
        7 FORGLOOP                         R2 2 ; [-3]
        9 GETIMPORT                        R2 K2 [error]
       11 LOADK                            R3 K3 ["No MCP servers found in instructions"]
       12 CALL                             R2 1 0
       13 LOADNIL                          R1
       14 GETTABLEKS                       R3 R0 K0 ["mcpServers"]
       16 GETTABLE                         R2 R3 R1
       17 LOADK                            R3 K4 ["\"%*\""]
       18 GETTABLEKS                       R5 R2 K5 ["command"]
       20 NAMECALL                         R3 R3 K6 ["format"]
       22 CALL                             R3 2 1
       23 GETTABLEKS                       R5 R2 K7 ["args"]
       25 FASTCALL1                        TYPEOF R5 ; [+2]
       26 GETIMPORT                        R4 K9 [typeof]
       28 CALL                             R4 1 1
       29 JUMPIFNOTEQKS                    R4 K10 ["table"] ; [+22]
       31 GETTABLEKS                       R4 R2 K7 ["args"]
       33 LOADNIL                          R5
       34 LOADNIL                          R6
       35 FORGPREP                         R4
       36 FASTCALL1                        TYPEOF R8 ; [+3]
       37 MOVE                             R10 R8
       38 GETIMPORT                        R9 K9 [typeof]
       40 CALL                             R9 1 1
       41 JUMPIFNOTEQKS                    R9 K11 ["string"] ; [+8]
       43 MOVE                             R9 R3
       44 LOADK                            R10 K12 [" \"%*\""]
       45 MOVE                             R12 R8
       46 NAMECALL                         R10 R10 K6 ["format"]
       48 CALL                             R10 2 1
       49 CONCAT                           R3 R9 R10
       50 FORGLOOP                         R4 2 ; [-15]
       52 RETURN                           R3 1

PROTO_10:
        0 LOADK                            R1 K0 ["claude mcp add  --transport stdio Roblox_Studio -- %*"]
        1 GETUPVAL                         R3 0
        2 MOVE                             R4 R0
        3 CALL                             R3 1 1
        4 NAMECALL                         R1 R1 K1 ["format"]
        6 CALL                             R1 2 1
        7 RETURN                           R1 1

PROTO_11:
        0 GETTABLEKS                       R2 R1 K0 ["indicatorPath"]
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETTABLEKS                       R7 R0 K1 ["quickConnect"]
        7 GETTABLEKS                       R7 R7 K2 ["fileExistsAsync"]
        9 GETTABLEKS                       R8 R6 K3 ["indicator"]
       11 CALL                             R7 1 1
       12 JUMPIFNOT                        R7 ; [+2]
       13 LOADB                            R7 1
       14 RETURN                           R7 1
       15 FORGLOOP                         R2 2 ; [-11]
       17 LOADB                            R2 0
       18 RETURN                           R2 1

PROTO_12:
        0 GETTABLEKS                       R3 R0 K0 ["label"]
        2 GETTABLEKS                       R4 R1 K0 ["label"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["QuickConnectFileExistsAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_14:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 MOVE                             R3 R1
        8 JUMPIFNOT                        R3 ; [+4]
        9 JUMPIFEQKB                       R2 TRUE ; [+2]
       11 LOADB                            R3 0 +1
       12 LOADB                            R3 1
       13 RETURN                           R3 1

PROTO_15:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["QuickConnectReadFileAsync"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_16:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+2]
        8 MOVE                             R3 R2
        9 RETURN                           R3 1
       10 LOADNIL                          R3
       11 RETURN                           R3 1

PROTO_17:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["QuickConnectModifyFileAsync"]
        5 CALL                             R2 3 0
        6 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 NAMECALL                         R2 R2 K0 ["JsonEncodeAsync"]
        5 CALL                             R2 3 -1
        6 RETURN                           R2 -1

PROTO_19:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["JsonDecodeAsync"]
        4 CALL                             R1 2 -1
        5 RETURN                           R1 -1

PROTO_20:
        0 DUPTABLE                         R1 K2 [{"quickConnect", "json"}]
        1 DUPTABLE                         R2 K6 [{"fileExistsAsync", "readFileAsync", "modifyFileAsync"}]
        2 NEWCLOSURE                       R3 P0
        3 CAPTURE                          VAL R0
        4 SETTABLEKS                       R3 R2 K3 ["fileExistsAsync"]
        6 NEWCLOSURE                       R3 P1
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R3 R2 K4 ["readFileAsync"]
       10 NEWCLOSURE                       R3 P2
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R3 R2 K5 ["modifyFileAsync"]
       14 SETTABLEKS                       R2 R1 K0 ["quickConnect"]
       16 DUPTABLE                         R2 K9 [{"encodeAsync", "decodeAsync"}]
       17 NEWCLOSURE                       R3 P3
       18 CAPTURE                          VAL R0
       19 SETTABLEKS                       R3 R2 K7 ["encodeAsync"]
       21 NEWCLOSURE                       R3 P4
       22 CAPTURE                          VAL R0
       23 SETTABLEKS                       R3 R2 K8 ["decodeAsync"]
       25 SETTABLEKS                       R2 R1 K1 ["json"]
       27 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Util"]
       13 GETTABLEKS                       R2 R2 K8 ["Services"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Hooks"]
       22 GETTABLEKS                       R3 R3 K10 ["useMcpServer"]
       24 CALL                             R2 1 1
       25 DUPCLOSURE                       R3 K11 [PROTO_0]
       26 DUPCLOSURE                       R4 K12 [PROTO_1]
       27 DUPCLOSURE                       R5 K13 [PROTO_2]
       28 CAPTURE                          VAL R4
       29 DUPCLOSURE                       R6 K14 [PROTO_5]
       30 CAPTURE                          VAL R4
       31 DUPCLOSURE                       R7 K15 [PROTO_6]
       32 CAPTURE                          VAL R4
       33 DUPCLOSURE                       R8 K16 [PROTO_8]
       34 CAPTURE                          VAL R4
       35 DUPCLOSURE                       R9 K17 [PROTO_9]
       36 DUPTABLE                         R10 K24 [{"antigravity", "codex", "claude_code", "claude_desktop", "cursor", "vscode"}]
       37 DUPTABLE                         R11 K29 [{["label"] = "Antigravity", ["indicatorPath"], ["data"]}]
       38 NEWTABLE                         R12 0 1
       40 DUPTABLE                         R13 K32 [{["indicator"] = "~/.gemini/config/mcp_config.json"}]
       41 SETLIST                          R12 R13 1 [1]
       43 SETTABLEKS                       R12 R11 K27 ["indicatorPath"]
       45 DUPTABLE                         R12 K39 [{["kind"] = "toggle", ["noTransport"] = True, ["checkEnabledAsync"], ["setEnabledAsync"]}]
       46 SETTABLEKS                       R5 R12 K37 ["checkEnabledAsync"]
       48 SETTABLEKS                       R6 R12 K38 ["setEnabledAsync"]
       50 SETTABLEKS                       R12 R11 K28 ["data"]
       52 SETTABLEKS                       R11 R10 K18 ["antigravity"]
       54 DUPTABLE                         R11 K41 [{["label"] = "ChatGPT (codex)", ["indicatorPath"], ["data"]}]
       55 NEWTABLE                         R12 0 2
       57 DUPTABLE                         R13 K45 [{["indicator"] = "~/.codex/tmp", ["config"] = "~/.codex/config.toml"}]
       58 DUPTABLE                         R14 K48 [{["indicator"] = "%CODEX_HOME%\\tmp", ["config"] = "%CODEX_HOME%\\config.toml"}]
       59 SETLIST                          R12 R13 2 [1]
       61 SETTABLEKS                       R12 R11 K27 ["indicatorPath"]
       63 DUPTABLE                         R12 K49 [{["kind"] = "toggle", ["checkEnabledAsync"], ["setEnabledAsync"]}]
       64 SETTABLEKS                       R7 R12 K37 ["checkEnabledAsync"]
       66 SETTABLEKS                       R8 R12 K38 ["setEnabledAsync"]
       68 SETTABLEKS                       R12 R11 K28 ["data"]
       70 SETTABLEKS                       R11 R10 K19 ["codex"]
       72 DUPTABLE                         R11 K51 [{["label"] = "Claude Code CLI", ["indicatorPath"], ["data"]}]
       73 NEWTABLE                         R12 0 2
       75 DUPTABLE                         R13 K53 [{["indicator"] = "~/.claude.json"}]
       76 DUPTABLE                         R14 K55 [{["indicator"] = "%CLAUDE_CONFIG_DIR%\\.claude.json"}]
       77 SETLIST                          R12 R13 2 [1]
       79 SETTABLEKS                       R12 R11 K27 ["indicatorPath"]
       81 DUPTABLE                         R12 K58 [{["kind"] = "command", ["formatCommand"]}]
       82 DUPCLOSURE                       R13 K59 [PROTO_10]
       83 CAPTURE                          VAL R9
       84 SETTABLEKS                       R13 R12 K57 ["formatCommand"]
       86 SETTABLEKS                       R12 R11 K28 ["data"]
       88 SETTABLEKS                       R11 R10 K20 ["claude_code"]
       90 DUPTABLE                         R11 K61 [{["label"] = "Claude Desktop", ["indicatorPath"], ["data"]}]
       91 NEWTABLE                         R12 0 2
       93 DUPTABLE                         R13 K63 [{["indicator"] = "~/Library/Application Support/Claude/claude_desktop_config.json"}]
       94 DUPTABLE                         R14 K65 [{["indicator"] = "%LOCALAPPDATA%\\Packages\\Claude_*\\LocalCache\\Roaming\\Claude\\claude_desktop_config.json"}]
       95 SETLIST                          R12 R13 2 [1]
       97 SETTABLEKS                       R12 R11 K27 ["indicatorPath"]
       99 DUPTABLE                         R12 K49 [{["kind"] = "toggle", ["checkEnabledAsync"], ["setEnabledAsync"]}]
      100 SETTABLEKS                       R5 R12 K37 ["checkEnabledAsync"]
      102 SETTABLEKS                       R6 R12 K38 ["setEnabledAsync"]
      104 SETTABLEKS                       R12 R11 K28 ["data"]
      106 SETTABLEKS                       R11 R10 K21 ["claude_desktop"]
      108 DUPTABLE                         R11 K67 [{["label"] = "Cursor", ["indicatorPath"], ["data"]}]
      109 NEWTABLE                         R12 0 1
      111 DUPTABLE                         R13 K70 [{["indicator"] = "~/.cursor", ["config"] = "~/.cursor/mcp.json"}]
      112 SETLIST                          R12 R13 1 [1]
      114 SETTABLEKS                       R12 R11 K27 ["indicatorPath"]
      116 DUPTABLE                         R12 K49 [{["kind"] = "toggle", ["checkEnabledAsync"], ["setEnabledAsync"]}]
      117 SETTABLEKS                       R5 R12 K37 ["checkEnabledAsync"]
      119 SETTABLEKS                       R6 R12 K38 ["setEnabledAsync"]
      121 SETTABLEKS                       R12 R11 K28 ["data"]
      123 SETTABLEKS                       R11 R10 K22 ["cursor"]
      125 DUPTABLE                         R11 K72 [{["label"] = "Visual Studio Code", ["indicatorPath"], ["data"]}]
      126 NEWTABLE                         R12 0 2
      128 DUPTABLE                         R13 K75 [{["indicator"] = "~/Library/Application Support/Code/User", ["config"] = "~/Library/Application Support/Code/User/mcp.json"}]
      129 DUPTABLE                         R14 K78 [{["indicator"] = "%APPDATA%\\Code\\User", ["config"] = "%APPDATA%\\Code\\User\\mcp.json"}]
      130 SETLIST                          R12 R13 2 [1]
      132 SETTABLEKS                       R12 R11 K27 ["indicatorPath"]
      134 DUPTABLE                         R12 K81 [{["kind"] = "toggle", ["mcpJSONEntry"] = "servers", ["checkEnabledAsync"], ["setEnabledAsync"]}]
      135 SETTABLEKS                       R5 R12 K37 ["checkEnabledAsync"]
      137 SETTABLEKS                       R6 R12 K38 ["setEnabledAsync"]
      139 SETTABLEKS                       R12 R11 K28 ["data"]
      141 SETTABLEKS                       R11 R10 K23 ["vscode"]
      143 DUPCLOSURE                       R11 K82 [PROTO_11]
      144 NEWTABLE                         R12 0 0
      146 MOVE                             R13 R10
      147 LOADNIL                          R14
      148 LOADNIL                          R15
      149 FORGPREP                         R13
      150 SETTABLEKS                       R16 R17 K83 ["id"]
      152 SETTABLEKS                       R11 R17 K84 ["isAvailableAsync"]
      154 GETIMPORT                        R18 K87 [table.freeze]
      156 MOVE                             R19 R17
      157 CALL                             R18 1 0
      158 FASTCALL2                        TABLE_INSERT R12 R17 ; [+5]
      160 MOVE                             R19 R12
      161 MOVE                             R20 R17
      162 GETIMPORT                        R18 K89 [table.insert]
      164 CALL                             R18 2 0
      165 FORGLOOP                         R13 2 ; [-16]
      167 GETIMPORT                        R13 K91 [table.sort]
      169 MOVE                             R14 R12
      170 DUPCLOSURE                       R15 K92 [PROTO_12]
      171 CALL                             R13 2 0
      172 GETIMPORT                        R13 K87 [table.freeze]
      174 MOVE                             R14 R12
      175 CALL                             R13 1 0
      176 DUPCLOSURE                       R13 K93 [PROTO_20]
      177 DUPTABLE                         R14 K96 [{"entries", "getEnvironment"}]
      178 SETTABLEKS                       R12 R14 K94 ["entries"]
      180 SETTABLEKS                       R13 R14 K95 ["getEnvironment"]
      182 RETURN                           R14 1
