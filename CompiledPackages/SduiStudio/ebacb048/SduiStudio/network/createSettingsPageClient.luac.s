PROTO_0:
        0 GETTABLEKS                       R3 R0 K1 ["BaseUrl"]
        2 ORK                              R2 R3 K0 [""]
        3 FASTCALL1                        TOSTRING R2 ; [+2]
        4 GETIMPORT                        R1 K3 [tostring]
        6 CALL                             R1 1 1
        7 GETIMPORT                        R3 K7 [string.match]
        9 MOVE                             R4 R1
       10 LOADK                            R5 K8 ["^https?://([^/]+)"]
       11 CALL                             R3 2 1
       12 ORK                              R2 R3 K4 ["roblox.com"]
       13 JUMPIFNOTEQKS                    R2 K0 [""] ; [+2]
       15 LOADK                            R2 K4 ["roblox.com"]
       16 GETIMPORT                        R3 K10 [string.gsub]
       18 MOVE                             R4 R2
       19 LOADK                            R5 K11 ["^www%."]
       20 LOADK                            R6 K0 [""]
       21 CALL                             R3 3 1
       22 MOVE                             R2 R3
       23 LOADK                            R3 K12 ["https://apis.%*/landing-page-api"]
       24 MOVE                             R5 R2
       25 NAMECALL                         R3 R3 K13 ["format"]
       27 CALL                             R3 2 1
       28 RETURN                           R3 1

PROTO_1:
        0 GETIMPORT                        R2 K2 [string.match]
        2 MOVE                             R3 R0
        3 LOADK                            R4 K3 ["^[%w%-]+$"]
        4 CALL                             R2 2 1
        5 JUMPIFNOTEQKNIL                  R2 ; [+2]
        7 LOADB                            R1 0 +1
        8 LOADB                            R1 1
        9 RETURN                           R1 1

PROTO_2:
        0 LOADB                            R2 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R4 R0
        3 GETIMPORT                        R3 K1 [type]
        5 CALL                             R3 1 1
        6 JUMPIFNOTEQKS                    R3 K2 ["number"] ; [+6]
        8 LOADN                            R3 0
        9 JUMPIFLT                         R3 R0 ; [+2]
       11 LOADB                            R2 0 +1
       12 LOADB                            R2 1
       13 FASTCALL2K                       ASSERT R2 K3 ; [+4]
       15 LOADK                            R3 K3 ["Settings page universeId must be positive"]
       16 GETIMPORT                        R1 K5 [assert]
       18 CALL                             R1 2 0
       19 GETUPVAL                         R2 0
       20 GETTABLEKS                       R2 R2 K6 ["getBaseUrlOverride"]
       22 JUMPIFNOT                        R2 ; [+5]
       23 GETUPVAL                         R1 0
       24 GETTABLEKS                       R1 R1 K6 ["getBaseUrlOverride"]
       26 CALL                             R1 0 1
       27 JUMP                             ; [+1]
       28 LOADK                            R1 K7 [""]
       29 FASTCALL1                        TYPE R1 ; [+3]
       30 MOVE                             R4 R1
       31 GETIMPORT                        R3 K1 [type]
       33 CALL                             R3 1 1
       34 JUMPIFNOTEQKS                    R3 K8 ["string"] ; [+10]
       36 JUMPIFEQKS                       R1 K7 [""] ; [+8]
       38 GETIMPORT                        R2 K10 [string.gsub]
       40 MOVE                             R3 R1
       41 LOADK                            R4 K11 ["/+$"]
       42 LOADK                            R5 K7 [""]
       43 CALL                             R2 3 1
       44 JUMP                             ; [+30]
       45 GETUPVAL                         R3 1
       46 GETTABLEKS                       R6 R3 K12 ["BaseUrl"]
       48 ORK                              R5 R6 K7 [""]
       49 FASTCALL1                        TOSTRING R5 ; [+2]
       50 GETIMPORT                        R4 K14 [tostring]
       52 CALL                             R4 1 1
       53 GETIMPORT                        R6 K17 [string.match]
       55 MOVE                             R7 R4
       56 LOADK                            R8 K18 ["^https?://([^/]+)"]
       57 CALL                             R6 2 1
       58 ORK                              R5 R6 K15 ["roblox.com"]
       59 JUMPIFNOTEQKS                    R5 K7 [""] ; [+2]
       61 LOADK                            R5 K15 ["roblox.com"]
       62 GETIMPORT                        R6 K10 [string.gsub]
       64 MOVE                             R7 R5
       65 LOADK                            R8 K19 ["^www%."]
       66 LOADK                            R9 K7 [""]
       67 CALL                             R6 3 1
       68 MOVE                             R5 R6
       69 LOADK                            R6 K20 ["https://apis.%*/landing-page-api"]
       70 MOVE                             R8 R5
       71 NAMECALL                         R6 R6 K21 ["format"]
       73 CALL                             R6 2 1
       74 MOVE                             R2 R6
       75 LOADK                            R3 K22 ["%*/v1/universes/%*/%*"]
       76 MOVE                             R5 R2
       77 MOVE                             R6 R0
       78 GETUPVAL                         R7 0
       79 GETTABLEKS                       R7 R7 K23 ["resourcePath"]
       81 NAMECALL                         R3 R3 K21 ["format"]
       83 CALL                             R3 4 1
       84 RETURN                           R3 1

PROTO_3:
        0 SETUPVAL                         R0 0
        1 SETUPVAL                         R1 1
        2 LOADB                            R2 1
        3 SETUPVAL                         R2 2
        4 GETUPVAL                         R2 3
        5 NAMECALL                         R2 R2 K0 ["Fire"]
        7 CALL                             R2 1 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 NAMECALL                         R0 R0 K0 ["Start"]
        8 CALL                             R0 2 0
        9 RETURN                           R0 0

PROTO_5:
        0 JUMPIFNOT                        R3 ; [+8]
        1 MOVE                             R4 R3
        2 LOADK                            R5 K0 ["%* %*"]
        3 MOVE                             R7 R0
        4 MOVE                             R8 R1
        5 NAMECALL                         R5 R5 K1 ["format"]
        7 CALL                             R5 3 1
        8 CALL                             R4 1 0
        9 DUPTABLE                         R4 K3 [{"Accept"}]
       10 JUMPIFNOTEQKNIL                  R2 ; [+3]
       12 LOADK                            R5 K4 ["application/x-protobuf"]
       13 JUMP                             ; [+1]
       14 LOADK                            R5 K5 ["application/json"]
       15 SETTABLEKS                       R5 R4 K2 ["Accept"]
       17 JUMPIFNOTEQKS                    R0 K6 ["GET"] ; [+9]
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K7 ["supportsVersionedTemplate"]
       22 JUMPIFNOTEQKB                    R5 TRUE ; [+4]
       24 LOADK                            R5 K8 ["1"]
       25 SETTABLEKS                       R5 R4 K9 ["X-Roblox-Form-Template-Capability"]
       27 JUMPIFEQKNIL                     R2 ; [+4]
       29 LOADK                            R5 K5 ["application/json"]
       30 SETTABLEKS                       R5 R4 K10 ["Content-Type"]
       32 GETUPVAL                         R5 1
       33 DUPTABLE                         R7 K15 [{"Url", "Method", "Headers", "Body"}]
       34 SETTABLEKS                       R1 R7 K11 ["Url"]
       36 SETTABLEKS                       R0 R7 K12 ["Method"]
       38 SETTABLEKS                       R4 R7 K13 ["Headers"]
       40 SETTABLEKS                       R2 R7 K14 ["Body"]
       42 NAMECALL                         R5 R5 K16 ["RequestInternal"]
       44 CALL                             R5 2 1
       45 GETIMPORT                        R6 K19 [Instance.new]
       47 LOADK                            R7 K20 ["BindableEvent"]
       48 CALL                             R6 1 1
       49 LOADB                            R7 0
       50 LOADB                            R8 0
       51 LOADNIL                          R9
       52 NEWCLOSURE                       R11 P0
       53 CAPTURE                          VAL R5
       54 CAPTURE                          REF R8
       55 CAPTURE                          REF R9
       56 CAPTURE                          REF R7
       57 CAPTURE                          VAL R6
       58 FASTPCALL                        pcall 1 ; [+2]
       59 GETIMPORT                        R10 K22 [pcall]
       61 CALL                             R10 1 2
       62 JUMPIF                           R10 ; [+8]
       63 NAMECALL                         R12 R6 K23 ["Destroy"]
       65 CALL                             R12 1 0
       66 GETIMPORT                        R12 K25 [error]
       68 MOVE                             R13 R11
       69 LOADN                            R14 0
       70 CALL                             R12 2 0
       71 JUMPIF                           R7 ; [+5]
       72 GETTABLEKS                       R12 R6 K26 ["Event"]
       74 NAMECALL                         R12 R12 K27 ["Wait"]
       76 CALL                             R12 1 0
       77 NAMECALL                         R12 R6 K23 ["Destroy"]
       79 CALL                             R12 1 0
       80 CLOSEUPVALS                      R7
       81 RETURN                           R8 2

PROTO_6:
        0 JUMPIFNOT                        R1 ; [+3]
        1 GETTABLEKS                       R2 R1 K0 ["StatusCode"]
        3 JUMP                             ; [+1]
        4 LOADNIL                          R2
        5 JUMPIFNOT                        R1 ; [+3]
        6 GETTABLEKS                       R3 R1 K1 ["Body"]
        8 JUMP                             ; [+1]
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FASTCALL1                        TYPE R3 ; [+3]
       12 MOVE                             R6 R3
       13 GETIMPORT                        R5 K3 [type]
       15 CALL                             R5 1 1
       16 JUMPIFNOTEQKS                    R5 K4 ["string"] ; [+41]
       18 GETUPVAL                         R6 0
       19 GETTABLEKS                       R6 R6 K5 ["JSONDecode"]
       21 GETUPVAL                         R7 0
       22 MOVE                             R8 R3
       23 FASTPCALL                        pcall 3 ; [+2]
       24 GETIMPORT                        R5 K7 [pcall]
       26 CALL                             R5 3 2
       27 JUMPIFNOT                        R5 ; [+10]
       28 FASTCALL1                        TYPE R6 ; [+3]
       29 MOVE                             R9 R6
       30 GETIMPORT                        R8 K3 [type]
       32 CALL                             R8 1 1
       33 JUMPIFNOTEQKS                    R8 K8 ["table"] ; [+4]
       35 GETTABLEKS                       R7 R6 K9 ["errors"]
       37 JUMP                             ; [+1]
       38 LOADNIL                          R7
       39 FASTCALL1                        TYPE R7 ; [+3]
       40 MOVE                             R10 R7
       41 GETIMPORT                        R9 K3 [type]
       43 CALL                             R9 1 1
       44 JUMPIFNOTEQKS                    R9 K8 ["table"] ; [+3]
       46 GETTABLEN                        R8 R7 1
       47 JUMP                             ; [+1]
       48 LOADNIL                          R8
       49 FASTCALL1                        TYPE R8 ; [+3]
       50 MOVE                             R10 R8
       51 GETIMPORT                        R9 K3 [type]
       53 CALL                             R9 1 1
       54 JUMPIFNOTEQKS                    R9 K8 ["table"] ; [+3]
       56 GETTABLEKS                       R4 R8 K10 ["message"]
       58 FASTCALL1                        TYPE R4 ; [+3]
       59 MOVE                             R7 R4
       60 GETIMPORT                        R6 K3 [type]
       62 CALL                             R6 1 1
       63 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+16]
       65 JUMPIFEQKS                       R4 K11 [""] ; [+14]
       67 GETIMPORT                        R6 K13 [string.gsub]
       69 MOVE                             R7 R4
       70 LOADK                            R8 K14 ["%c"]
       71 LOADK                            R9 K15 [" "]
       72 CALL                             R6 3 1
       73 LOADN                            R7 1
       74 LOADN                            R8 200
       75 FASTCALL                         STRING_SUB ; [+2]
       76 GETIMPORT                        R5 K17 [string.sub]
       78 CALL                             R5 3 1
       79 JUMP                             ; [+1]
       80 LOADK                            R5 K18 ["Please try again."]
       81 JUMPIFNOTEQKS                    R0 K19 ["GET"] ; [+3]
       83 LOADK                            R6 K20 ["load the form"]
       84 JUMP                             ; [+1]
       85 LOADK                            R6 K21 ["save changes"]
       86 FASTCALL1                        TYPE R2 ; [+3]
       87 MOVE                             R9 R2
       88 GETIMPORT                        R8 K3 [type]
       90 CALL                             R8 1 1
       91 JUMPIFNOTEQKS                    R8 K22 ["number"] ; [+7]
       93 LOADK                            R7 K23 [" (HTTP %*)"]
       94 MOVE                             R9 R2
       95 NAMECALL                         R7 R7 K24 ["format"]
       97 CALL                             R7 2 1
       98 JUMP                             ; [+1]
       99 LOADK                            R7 K11 [""]
      100 GETIMPORT                        R8 K26 [error]
      102 LOADK                            R9 K27 ["Could not %*%*. %*"]
      103 MOVE                             R11 R6
      104 MOVE                             R12 R7
      105 MOVE                             R13 R5
      106 NAMECALL                         R9 R9 K24 ["format"]
      108 CALL                             R9 4 1
      109 LOADN                            R10 0
      110 CALL                             R8 2 0
      111 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 CALL                             R2 1 1
        3 GETUPVAL                         R3 1
        4 LOADK                            R4 K0 ["GET"]
        5 MOVE                             R5 R2
        6 LOADNIL                          R6
        7 MOVE                             R7 R1
        8 CALL                             R3 4 2
        9 JUMPIFNOT                        R4 ; [+3]
       10 GETTABLEKS                       R5 R4 K1 ["StatusCode"]
       12 JUMP                             ; [+1]
       13 LOADNIL                          R5
       14 JUMPIFNOT                        R4 ; [+3]
       15 GETTABLEKS                       R6 R4 K2 ["Body"]
       17 JUMP                             ; [+1]
       18 LOADNIL                          R6
       19 JUMPIFNOT                        R3 ; [+13]
       20 FASTCALL1                        TYPE R5 ; [+3]
       21 MOVE                             R8 R5
       22 GETIMPORT                        R7 K4 [type]
       24 CALL                             R7 1 1
       25 JUMPIFNOTEQKS                    R7 K5 ["number"] ; [+7]
       27 LOADN                            R7 200
       28 JUMPIFLT                         R5 R7 ; [+4]
       30 LOADN                            R7 300
       31 JUMPIFNOTLE                      R7 R5 ; [+5]
       33 GETUPVAL                         R7 2
       34 LOADK                            R8 K0 ["GET"]
       35 MOVE                             R9 R4
       36 CALL                             R7 2 0
       37 FASTCALL1                        TYPE R6 ; [+3]
       38 MOVE                             R10 R6
       39 GETIMPORT                        R9 K4 [type]
       41 CALL                             R9 1 1
       42 JUMPIFEQKS                       R9 K6 ["string"] ; [+2]
       44 LOADB                            R8 0 +1
       45 LOADB                            R8 1
       46 LOADK                            R9 K7 ["GET %* returned no Settings page body"]
       47 MOVE                             R11 R2
       48 NAMECALL                         R9 R9 K8 ["format"]
       50 CALL                             R9 2 1
       51 FASTCALL2                        ASSERT R8 R9 ; [+3]
       53 GETIMPORT                        R7 K10 [assert]
       55 CALL                             R7 2 0
       56 GETUPVAL                         R7 3
       57 GETTABLEKS                       R7 R7 K11 ["decodePage"]
       59 MOVE                             R8 R6
       60 CALL                             R7 1 -1
       61 RETURN                           R7 -1

PROTO_8:
        0 GETUPVAL                         R3 0
        1 MOVE                             R4 R0
        2 CALL                             R3 1 1
        3 GETUPVAL                         R5 1
        4 GETTABLEKS                       R5 R5 K0 ["saveAction"]
        6 JUMPIFNOT                        R5 ; [+9]
        7 LOADK                            R4 K1 ["%*/%*"]
        8 MOVE                             R6 R3
        9 GETUPVAL                         R7 1
       10 GETTABLEKS                       R7 R7 K0 ["saveAction"]
       12 NAMECALL                         R4 R4 K2 ["format"]
       14 CALL                             R4 3 1
       15 JUMP                             ; [+1]
       16 MOVE                             R4 R3
       17 GETUPVAL                         R5 2
       18 MOVE                             R7 R1
       19 NAMECALL                         R5 R5 K3 ["JSONEncode"]
       21 CALL                             R5 2 1
       22 GETUPVAL                         R6 3
       23 GETUPVAL                         R7 1
       24 GETTABLEKS                       R7 R7 K4 ["saveMethod"]
       26 MOVE                             R8 R4
       27 MOVE                             R9 R5
       28 MOVE                             R10 R2
       29 CALL                             R6 4 2
       30 JUMPIFNOT                        R7 ; [+3]
       31 GETTABLEKS                       R8 R7 K5 ["StatusCode"]
       33 JUMP                             ; [+1]
       34 LOADNIL                          R8
       35 JUMPIFNOT                        R7 ; [+3]
       36 GETTABLEKS                       R9 R7 K6 ["Body"]
       38 JUMP                             ; [+1]
       39 LOADNIL                          R9
       40 JUMPIFNOT                        R6 ; [+4]
       41 JUMPIFEQKN                       R8 K7 [200] ; [+9]
       43 JUMPIFEQKN                       R8 K8 [207] ; [+7]
       45 GETUPVAL                         R10 4
       46 GETUPVAL                         R11 1
       47 GETTABLEKS                       R11 R11 K4 ["saveMethod"]
       49 MOVE                             R12 R7
       50 CALL                             R10 2 0
       51 FASTCALL1                        TYPE R9 ; [+3]
       52 MOVE                             R13 R9
       53 GETIMPORT                        R12 K10 [type]
       55 CALL                             R12 1 1
       56 JUMPIFEQKS                       R12 K11 ["string"] ; [+2]
       58 LOADB                            R11 0 +1
       59 LOADB                            R11 1
       60 LOADK                            R12 K12 ["%* %* returned no Settings page body"]
       61 GETUPVAL                         R14 1
       62 GETTABLEKS                       R14 R14 K4 ["saveMethod"]
       64 MOVE                             R15 R4
       65 NAMECALL                         R12 R12 K2 ["format"]
       67 CALL                             R12 3 1
       68 FASTCALL2                        ASSERT R11 R12 ; [+3]
       70 GETIMPORT                        R10 K14 [assert]
       72 CALL                             R10 2 0
       73 GETUPVAL                         R10 2
       74 MOVE                             R12 R9
       75 NAMECALL                         R10 R10 K15 ["JSONDecode"]
       77 CALL                             R10 2 1
       78 FASTCALL1                        TYPE R10 ; [+3]
       79 MOVE                             R14 R10
       80 GETIMPORT                        R13 K10 [type]
       82 CALL                             R13 1 1
       83 JUMPIFEQKS                       R13 K16 ["table"] ; [+2]
       85 LOADB                            R12 0 +1
       86 LOADB                            R12 1
       87 LOADK                            R13 K17 ["%* %* returned an invalid Settings page body"]
       88 GETUPVAL                         R15 1
       89 GETTABLEKS                       R15 R15 K4 ["saveMethod"]
       91 MOVE                             R16 R4
       92 NAMECALL                         R13 R13 K2 ["format"]
       94 CALL                             R13 3 1
       95 FASTCALL2                        ASSERT R12 R13 ; [+3]
       97 GETIMPORT                        R11 K14 [assert]
       99 CALL                             R11 2 0
      100 SETTABLEKS                       R8 R10 K18 ["status"]
      102 RETURN                           R10 1

PROTO_9:
        0 LOADB                            R2 0
        1 GETTABLEKS                       R4 R0 K0 ["resourcePath"]
        3 FASTCALL1                        TYPE R4 ; [+2]
        4 GETIMPORT                        R3 K2 [type]
        6 CALL                             R3 1 1
        7 JUMPIFNOTEQKS                    R3 K3 ["string"] ; [+12]
        9 GETTABLEKS                       R3 R0 K0 ["resourcePath"]
       11 GETIMPORT                        R4 K5 [string.match]
       13 MOVE                             R5 R3
       14 LOADK                            R6 K6 ["^[%w%-]+$"]
       15 CALL                             R4 2 1
       16 JUMPIFNOTEQKNIL                  R4 ; [+2]
       18 LOADB                            R2 0 +1
       19 LOADB                            R2 1
       20 FASTCALL2K                       ASSERT R2 K7 ; [+4]
       22 LOADK                            R3 K7 ["Settings page resourcePath must be one URL segment"]
       23 GETIMPORT                        R1 K9 [assert]
       25 CALL                             R1 2 0
       26 LOADB                            R2 1
       27 GETTABLEKS                       R3 R0 K10 ["saveMethod"]
       29 JUMPIFEQKS                       R3 K11 ["PATCH"] ; [+7]
       31 GETTABLEKS                       R3 R0 K10 ["saveMethod"]
       33 JUMPIFEQKS                       R3 K12 ["POST"] ; [+2]
       35 LOADB                            R2 0 +1
       36 LOADB                            R2 1
       37 FASTCALL2K                       ASSERT R2 K13 ; [+4]
       39 LOADK                            R3 K13 ["Settings page saveMethod must be PATCH or POST"]
       40 GETIMPORT                        R1 K9 [assert]
       42 CALL                             R1 2 0
       43 LOADB                            R2 1
       44 GETTABLEKS                       R3 R0 K14 ["saveAction"]
       46 JUMPIFEQKNIL                     R3 ; [+12]
       48 GETTABLEKS                       R3 R0 K14 ["saveAction"]
       50 GETIMPORT                        R4 K5 [string.match]
       52 MOVE                             R5 R3
       53 LOADK                            R6 K6 ["^[%w%-]+$"]
       54 CALL                             R4 2 1
       55 JUMPIFNOTEQKNIL                  R4 ; [+2]
       57 LOADB                            R2 0 +1
       58 LOADB                            R2 1
       59 FASTCALL2K                       ASSERT R2 K15 ; [+4]
       61 LOADK                            R3 K15 ["Settings page saveAction must be one URL segment"]
       62 GETIMPORT                        R1 K9 [assert]
       64 CALL                             R1 2 0
       65 GETTABLEKS                       R4 R0 K16 ["decodePage"]
       67 FASTCALL1                        TYPE R4 ; [+2]
       68 GETIMPORT                        R3 K2 [type]
       70 CALL                             R3 1 1
       71 JUMPIFEQKS                       R3 K17 ["function"] ; [+2]
       73 LOADB                            R2 0 +1
       74 LOADB                            R2 1
       75 FASTCALL2K                       ASSERT R2 K18 ; [+4]
       77 LOADK                            R3 K18 ["Settings page decodePage must be a function"]
       78 GETIMPORT                        R1 K9 [assert]
       80 CALL                             R1 2 0
       81 GETTABLEKS                       R1 R0 K19 ["httpService"]
       83 JUMPIF                           R1 ; [+6]
       84 GETIMPORT                        R1 K21 [game]
       86 LOADK                            R3 K22 ["HttpService"]
       87 NAMECALL                         R1 R1 K23 ["GetService"]
       89 CALL                             R1 2 1
       90 GETTABLEKS                       R2 R0 K24 ["contentProvider"]
       92 JUMPIF                           R2 ; [+6]
       93 GETIMPORT                        R2 K21 [game]
       95 LOADK                            R4 K25 ["ContentProvider"]
       96 NAMECALL                         R2 R2 K23 ["GetService"]
       98 CALL                             R2 2 1
       99 NEWCLOSURE                       R3 P0
      100 CAPTURE                          VAL R0
      101 CAPTURE                          VAL R2
      102 NEWCLOSURE                       R4 P1
      103 CAPTURE                          VAL R0
      104 CAPTURE                          VAL R1
      105 NEWCLOSURE                       R5 P2
      106 CAPTURE                          VAL R1
      107 NEWCLOSURE                       R6 P3
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R5
      111 CAPTURE                          VAL R0
      112 NEWCLOSURE                       R7 P4
      113 CAPTURE                          VAL R3
      114 CAPTURE                          VAL R0
      115 CAPTURE                          VAL R1
      116 CAPTURE                          VAL R4
      117 CAPTURE                          VAL R5
      118 DUPTABLE                         R8 K28 [{"fetch", "save"}]
      119 SETTABLEKS                       R6 R8 K26 ["fetch"]
      121 SETTABLEKS                       R7 R8 K27 ["save"]
      123 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 DUPCLOSURE                       R2 K2 [PROTO_9]
        4 RETURN                           R2 1
