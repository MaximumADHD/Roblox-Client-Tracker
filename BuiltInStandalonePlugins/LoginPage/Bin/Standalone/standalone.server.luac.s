PROTO_0:
        0 GETIMPORT                        R0 K1 [plugin]
        2 LOADK                            R2 K2 ["LoginPluginBridge"]
        3 NAMECALL                         R0 R0 K3 ["GetPluginComponent"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+7]
        2 GETUPVAL                         R0 0
        3 LOADNIL                          R2
        4 NAMECALL                         R0 R0 K0 ["render"]
        6 CALL                             R0 2 0
        7 LOADNIL                          R0
        8 SETUPVAL                         R0 0
        9 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["LoginPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [plugin]
        9 LOADK                            R3 K6 ["__RBX_PreInit"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstChild"]
       12 CALL                             R1 2 1
       13 JUMPIFEQKNIL                     R1 ; [+4]
       15 LOADNIL                          R2
       16 SETTABLEKS                       R2 R1 K8 ["Parent"]
       18 GETIMPORT                        R2 K10 [require]
       20 GETTABLEKS                       R3 R0 K11 ["Bin"]
       22 GETTABLEKS                       R3 R3 K12 ["Common"]
       24 GETTABLEKS                       R3 R3 K13 ["defineLuaFlags"]
       26 CALL                             R2 1 1
       27 GETTABLEKS                       R3 R2 K14 ["getFFlagEnableLoginPage"]
       29 CALL                             R3 0 1
       30 JUMPIF                           R3 ; [+1]
       31 RETURN                           R0 0
       32 DUPCLOSURE                       R4 K15 [PROTO_0]
       33 FASTPCALL                        pcall 1 ; [+2]
       34 GETIMPORT                        R3 K17 [pcall]
       36 CALL                             R3 1 2
       37 JUMPIFNOT                        R3 ; [+1]
       38 JUMPIF                           R4 ; [+1]
       39 RETURN                           R0 0
       40 GETIMPORT                        R5 K10 [require]
       42 GETTABLEKS                       R6 R0 K18 ["Packages"]
       44 GETTABLEKS                       R6 R6 K19 ["TestLoader"]
       46 CALL                             R5 1 1
       47 GETTABLEKS                       R6 R5 K20 ["isCli"]
       49 CALL                             R6 0 1
       50 JUMPIFNOT                        R6 ; [+5]
       51 GETIMPORT                        R6 K22 [error]
       53 LOADK                            R7 K23 ["roblox-cli should not be loading standalone plugins"]
       54 CALL                             R6 1 0
       55 RETURN                           R0 0
       56 GETIMPORT                        R6 K10 [require]
       58 GETTABLEKS                       R7 R0 K18 ["Packages"]
       60 GETTABLEKS                       R7 R7 K24 ["React"]
       62 CALL                             R6 1 1
       63 GETIMPORT                        R7 K10 [require]
       65 GETTABLEKS                       R8 R0 K18 ["Packages"]
       67 GETTABLEKS                       R8 R8 K25 ["ReactRoblox"]
       69 CALL                             R7 1 1
       70 GETIMPORT                        R8 K10 [require]
       72 GETTABLEKS                       R9 R0 K26 ["Src"]
       74 GETTABLEKS                       R9 R9 K27 ["MainPlugin"]
       76 CALL                             R8 1 1
       77 GETTABLEKS                       R9 R6 K28 ["createElement"]
       79 MOVE                             R10 R8
       80 DUPTABLE                         R11 K31 [{"Plugin", "LoginPluginBridge"}]
       81 GETIMPORT                        R12 K5 [plugin]
       83 SETTABLEKS                       R12 R11 K29 ["Plugin"]
       85 SETTABLEKS                       R4 R11 K30 ["LoginPluginBridge"]
       87 CALL                             R9 2 1
       88 GETIMPORT                        R10 K34 [Instance.new]
       90 LOADK                            R11 K35 ["Frame"]
       91 CALL                             R10 1 1
       92 GETTABLEKS                       R11 R7 K36 ["createRoot"]
       94 MOVE                             R12 R10
       95 CALL                             R11 1 1
       96 FASTCALL2K                       ASSERT R11 K37 ; [+5]
       98 MOVE                             R13 R11
       99 LOADK                            R14 K37 ["Failed to create React root"]
      100 GETIMPORT                        R12 K39 [assert]
      102 CALL                             R12 2 0
      103 MOVE                             R14 R9
      104 NAMECALL                         R12 R11 K40 ["render"]
      106 CALL                             R12 2 0
      107 GETIMPORT                        R12 K5 [plugin]
      109 GETTABLEKS                       R12 R12 K41 ["Unloading"]
      111 NEWCLOSURE                       R14 P1
      112 CAPTURE                          REF R11
      113 NAMECALL                         R12 R12 K42 ["Connect"]
      115 CALL                             R12 2 0
      116 CLOSEUPVALS                      R11
      117 RETURN                           R0 0
