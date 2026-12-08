PROTO_0:
        0 LOADK                            R3 K0 ["jest.config"]
        1 LOADB                            R4 1
        2 NAMECALL                         R1 R0 K1 ["FindFirstChild"]
        4 CALL                             R1 3 1
        5 JUMPIFNOT                        R1 ; [+6]
        6 LOADK                            R4 K2 ["ModuleScript"]
        7 NAMECALL                         R2 R1 K3 ["IsA"]
        9 CALL                             R2 2 1
       10 JUMPIFNOT                        R2 ; [+1]
       11 RETURN                           R1 1
       12 LOADNIL                          R2
       13 RETURN                           R2 1

PROTO_1:
        0 NAMECALL                         R1 R0 K0 ["GetDescendants"]
        2 CALL                             R1 1 1
        3 GETIMPORT                        R2 K2 [ipairs]
        5 MOVE                             R3 R1
        6 CALL                             R2 1 3
        7 FORGPREP_INEXT                   R2
        8 GETTABLEKS                       R7 R6 K3 ["Name"]
       10 LOADK                            R9 K4 ["%.test"]
       11 NAMECALL                         R7 R7 K5 ["match"]
       13 CALL                             R7 2 1
       14 JUMPIF                           R7 ; [+9]
       15 LOADK                            R9 K6 ["ModuleScript"]
       16 NAMECALL                         R7 R6 K7 ["IsA"]
       18 CALL                             R7 2 1
       19 JUMPIFNOT                        R7 ; [+4]
       20 GETIMPORT                        R7 K9 [require]
       22 MOVE                             R8 R6
       23 CALL                             R7 1 0
       24 FORGLOOP                         R2 2 [inext] ; [-17]
       26 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R2 K1 [_G]
        2 GETTABLEKS                       R3 R1 K2 ["EnableRoactConfigs"]
        4 SETTABLEKS                       R3 R2 K3 ["__DEV__"]
        6 GETIMPORT                        R2 K1 [_G]
        8 LOADB                            R3 1
        9 SETTABLEKS                       R3 R2 K4 ["__ROACT_17_MOCK_SCHEDULER__"]
       11 GETIMPORT                        R2 K1 [_G]
       13 LOADB                            R3 1
       14 SETTABLEKS                       R3 R2 K5 ["__ROACT_17_INLINE_ACT__"]
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K6 ["Packages"]
       19 GETTABLEKS                       R3 R3 K7 ["_Index"]
       21 LOADK                            R5 K8 ["DeveloperFramework"]
       22 NAMECALL                         R3 R3 K9 ["FindFirstChild"]
       24 CALL                             R3 2 1
       25 JUMPIFNOT                        R3 ; [+10]
       26 GETUPVAL                         R2 0
       27 GETTABLEKS                       R2 R2 K6 ["Packages"]
       29 GETTABLEKS                       R2 R2 K7 ["_Index"]
       31 GETTABLEKS                       R2 R2 K8 ["DeveloperFramework"]
       33 GETTABLEKS                       R2 R2 K8 ["DeveloperFramework"]
       35 JUMP                             ; [+1]
       36 LOADNIL                          R2
       37 GETTABLEKS                       R3 R1 K10 ["RunUnitTests"]
       39 JUMPIFNOT                        R3 ; [+136]
       40 GETUPVAL                         R3 0
       41 GETTABLEKS                       R3 R3 K6 ["Packages"]
       43 GETTABLEKS                       R3 R3 K11 ["Dev"]
       45 LOADK                            R5 K12 ["Jest"]
       46 NAMECALL                         R3 R3 K9 ["FindFirstChild"]
       48 CALL                             R3 2 1
       49 JUMPIFNOT                        R3 ; [+10]
       50 GETUPVAL                         R3 0
       51 GETTABLEKS                       R3 R3 K6 ["Packages"]
       53 GETTABLEKS                       R3 R3 K11 ["Dev"]
       55 LOADK                            R5 K13 ["JestGlobals"]
       56 NAMECALL                         R3 R3 K9 ["FindFirstChild"]
       58 CALL                             R3 2 1
       59 JUMPIF                           R3 ; [+10]
       60 GETIMPORT                        R3 K15 [error]
       62 LOADK                            R4 K16 ["Please add both Jest and JestGlobals vers to Dev dependencies of %* to run tests. \nSee the guide https://roblox.github.io/jest-roblox-internal/upgrading-to-jest3 if you are migrating from Jest 2"]
       63 GETUPVAL                         R6 0
       64 GETTABLEKS                       R6 R6 K17 ["Name"]
       66 NAMECALL                         R4 R4 K18 ["format"]
       68 CALL                             R4 2 1
       69 CALL                             R3 1 0
       70 GETIMPORT                        R3 K20 [require]
       72 GETUPVAL                         R4 0
       73 GETTABLEKS                       R4 R4 K6 ["Packages"]
       75 GETTABLEKS                       R4 R4 K11 ["Dev"]
       77 GETTABLEKS                       R4 R4 K12 ["Jest"]
       79 CALL                             R3 1 1
       80 GETIMPORT                        R4 K20 [require]
       82 GETUPVAL                         R5 1
       83 GETTABLEKS                       R5 R5 K21 ["runJestAsync"]
       85 CALL                             R4 1 1
       86 GETUPVAL                         R6 0
       87 LOADK                            R9 K22 ["jest.config"]
       88 LOADB                            R10 1
       89 NAMECALL                         R7 R6 K9 ["FindFirstChild"]
       91 CALL                             R7 3 1
       92 JUMPIFNOT                        R7 ; [+7]
       93 LOADK                            R10 K23 ["ModuleScript"]
       94 NAMECALL                         R8 R7 K24 ["IsA"]
       96 CALL                             R8 2 1
       97 JUMPIFNOT                        R8 ; [+2]
       98 MOVE                             R5 R7
       99 JUMP                             ; [+1]
      100 LOADNIL                          R5
      101 LOADK                            R8 K25 ["failed to run Jest 3 tests for %* (no jest.config.lua file found)"]
      102 GETUPVAL                         R10 0
      103 GETTABLEKS                       R10 R10 K17 ["Name"]
      105 NAMECALL                         R8 R8 K18 ["format"]
      107 CALL                             R8 2 1
      108 FASTCALL2                        ASSERT R5 R8 ; [+4]
      110 MOVE                             R7 R5
      111 GETIMPORT                        R6 K27 [assert]
      113 CALL                             R6 2 0
      114 GETTABLEKS                       R7 R5 K28 ["Parent"]
      116 LOADK                            R8 K29 ["Jest config for %* must have a parent"]
      117 GETUPVAL                         R10 0
      118 GETTABLEKS                       R10 R10 K17 ["Name"]
      120 NAMECALL                         R8 R8 K18 ["format"]
      122 CALL                             R8 2 1
      123 FASTCALL2                        ASSERT R7 R8 ; [+3]
      125 GETIMPORT                        R6 K27 [assert]
      127 CALL                             R6 2 1
      128 MOVE                             R7 R4
      129 DUPTABLE                         R8 K34 [{"Jest", "rootDir", "projects", "suiteName", "options"}]
      130 SETTABLEKS                       R3 R8 K12 ["Jest"]
      132 SETTABLEKS                       R6 R8 K30 ["rootDir"]
      134 NEWTABLE                         R9 0 1
      136 MOVE                             R10 R6
      137 SETLIST                          R9 R10 1 [1]
      139 SETTABLEKS                       R9 R8 K31 ["projects"]
      141 GETUPVAL                         R9 0
      142 GETTABLEKS                       R9 R9 K17 ["Name"]
      144 SETTABLEKS                       R9 R8 K32 ["suiteName"]
      146 DUPTABLE                         R9 K39 [{["verbose"] = False, ["ci"] = True}]
      147 SETTABLEKS                       R9 R8 K33 ["options"]
      149 CALL                             R7 1 2
      150 JUMPIFNOTEQKS                    R7 K40 ["Rejected"] ; [+5]
      152 GETIMPORT                        R9 K42 [print]
      154 MOVE                             R10 R8
      155 CALL                             R9 1 0
      156 JUMPIFNOTEQKS                    R7 K43 ["Resolved"] ; [+15]
      158 GETTABLEKS                       R9 R8 K44 ["results"]
      160 GETTABLEKS                       R9 R9 K45 ["numFailedTestSuites"]
      162 LOADN                            R10 0
      163 JUMPIFLT                         R10 R9 ; [+8]
      165 GETTABLEKS                       R9 R8 K44 ["results"]
      167 GETTABLEKS                       R9 R9 K46 ["numFailedTests"]
      169 LOADN                            R10 0
      170 JUMPIFNOTLT                      R10 R9 ; [+5]
      172 GETIMPORT                        R9 K15 [error]
      174 LOADK                            R10 K47 ["Jest 3 test run failed"]
      175 CALL                             R9 1 0
      176 GETTABLEKS                       R3 R1 K48 ["RunTests"]
      178 JUMPIF                           R3 ; [+6]
      179 GETTABLEKS                       R3 R1 K49 ["RunRhodiumTests"]
      181 JUMPIF                           R3 ; [+3]
      182 GETTABLEKS                       R3 R1 K50 ["RunDeveloperFrameworkTests"]
      184 JUMPIFNOT                        R3 ; [+180]
      185 GETUPVAL                         R3 0
      186 GETTABLEKS                       R3 R3 K6 ["Packages"]
      188 GETTABLEKS                       R3 R3 K11 ["Dev"]
      190 LOADK                            R5 K13 ["JestGlobals"]
      191 NAMECALL                         R3 R3 K9 ["FindFirstChild"]
      193 CALL                             R3 2 1
      194 JUMPIF                           R3 ; [+10]
      195 GETIMPORT                        R3 K15 [error]
      197 LOADK                            R4 K51 ["Please add JestGlobals to Dev dependencies of %* to run tests"]
      198 GETUPVAL                         R6 0
      199 GETTABLEKS                       R6 R6 K17 ["Name"]
      201 NAMECALL                         R4 R4 K18 ["format"]
      203 CALL                             R4 2 1
      204 CALL                             R3 1 0
      205 GETIMPORT                        R3 K20 [require]
      207 GETUPVAL                         R4 0
      208 GETTABLEKS                       R4 R4 K6 ["Packages"]
      210 GETTABLEKS                       R4 R4 K11 ["Dev"]
      212 GETTABLEKS                       R4 R4 K13 ["JestGlobals"]
      214 CALL                             R3 1 1
      215 GETTABLEKS                       R4 R3 K52 ["TestEZ"]
      217 JUMPIF                           R4 ; [+10]
      218 GETIMPORT                        R4 K15 [error]
      220 LOADK                            R5 K53 ["Please use JestGlobals versions that has TestEZ (2.4.1) in %* to run tests"]
      221 GETUPVAL                         R7 0
      222 GETTABLEKS                       R7 R7 K17 ["Name"]
      224 NAMECALL                         R5 R5 K18 ["format"]
      226 CALL                             R5 2 1
      227 CALL                             R4 1 0
      228 GETTABLEKS                       R4 R3 K52 ["TestEZ"]
      230 GETTABLEKS                       R5 R4 K54 ["TestBootstrap"]
      232 GETTABLEKS                       R6 R4 K55 ["Reporters"]
      234 GETTABLEKS                       R6 R6 K56 ["TeamCityReporter"]
      236 GETTABLEKS                       R7 R4 K55 ["Reporters"]
      238 GETTABLEKS                       R7 R7 K57 ["TextReporter"]
      240 GETTABLEKS                       R8 R1 K58 ["LogTestsQuiet"]
      242 JUMPIFNOT                        R8 ; [+4]
      243 GETTABLEKS                       R8 R4 K55 ["Reporters"]
      245 GETTABLEKS                       R7 R8 K59 ["TextReporterQuiet"]
      247 GETIMPORT                        R9 K1 [_G]
      249 GETTABLEKS                       R8 R9 K60 ["TEAMCITY"]
      251 JUMPIFNOT                        R8 ; [+2]
      252 MOVE                             R7 R6
      253 JUMP                             ; [0]
      254 GETTABLEKS                       R8 R1 K48 ["RunTests"]
      256 JUMPIFNOT                        R8 ; [+26]
      257 GETUPVAL                         R8 2
      258 MOVE                             R9 R0
      259 CALL                             R8 1 0
      260 GETIMPORT                        R8 K42 [print]
      262 LOADK                            R9 K61 ["----- All %* Tests (Jest 2) ------"]
      263 GETUPVAL                         R11 0
      264 GETTABLEKS                       R11 R11 K17 ["Name"]
      266 NAMECALL                         R9 R9 K18 ["format"]
      268 CALL                             R9 2 1
      269 CALL                             R8 1 0
      270 NEWTABLE                         R10 0 1
      272 MOVE                             R11 R0
      273 SETLIST                          R10 R11 1 [1]
      275 MOVE                             R11 R7
      276 NAMECALL                         R8 R5 K62 ["run"]
      278 CALL                             R8 3 0
      279 GETIMPORT                        R8 K42 [print]
      281 LOADK                            R9 K63 ["----------------------------------"]
      282 CALL                             R8 1 0
      283 GETTABLEKS                       R8 R1 K49 ["RunRhodiumTests"]
      285 JUMPIFNOT                        R8 ; [+25]
      286 GETIMPORT                        R8 K42 [print]
      288 LOADK                            R9 K64 ["----- All %* Rhodium Tests ------"]
      289 GETUPVAL                         R11 0
      290 GETTABLEKS                       R11 R11 K17 ["Name"]
      292 NAMECALL                         R9 R9 K18 ["format"]
      294 CALL                             R9 2 1
      295 CALL                             R8 1 0
      296 NEWTABLE                         R10 0 1
      298 GETUPVAL                         R11 0
      299 GETTABLEKS                       R11 R11 K65 ["RhodiumTests"]
      301 SETLIST                          R10 R11 1 [1]
      303 MOVE                             R11 R7
      304 NAMECALL                         R8 R5 K62 ["run"]
      306 CALL                             R8 3 0
      307 GETIMPORT                        R8 K42 [print]
      309 LOADK                            R9 K63 ["----------------------------------"]
      310 CALL                             R8 1 0
      311 JUMPIFNOT                        R2 ; [+53]
      312 GETTABLEKS                       R8 R1 K50 ["RunDeveloperFrameworkTests"]
      314 JUMPIFNOT                        R8 ; [+50]
      315 GETIMPORT                        R8 K42 [print]
      317 LOADK                            R9 K66 ["----- All DeveloperFramework Tests ------"]
      318 CALL                             R8 1 0
      319 NEWTABLE                         R8 0 0
      321 GETIMPORT                        R9 K68 [ipairs]
      323 NAMECALL                         R10 R2 K69 ["GetChildren"]
      325 CALL                             R10 1 -1
      326 CALL                             R9 -1 3
      327 FORGPREP_INEXT                   R9
      328 LOADB                            R14 1
      329 GETTABLEKS                       R15 R13 K70 ["ClassName"]
      331 JUMPIFEQKS                       R15 K71 ["Folder"] ; [+7]
      333 GETTABLEKS                       R15 R13 K70 ["ClassName"]
      335 JUMPIFEQKS                       R15 K23 ["ModuleScript"] ; [+2]
      337 LOADB                            R14 0 +1
      338 LOADB                            R14 1
      339 JUMPIFNOT                        R14 ; [+14]
      340 GETTABLEKS                       R15 R13 K17 ["Name"]
      342 JUMPIFEQKS                       R15 K72 ["packages"] ; [+11]
      344 GETTABLEKS                       R15 R13 K17 ["Name"]
      346 JUMPIFEQKS                       R15 K6 ["Packages"] ; [+7]
      348 FASTCALL2                        TABLE_INSERT R8 R13 ; [+4]
      350 MOVE                             R16 R8
      351 MOVE                             R17 R13
      352 GETUPVAL                         R15 3
      353 CALL                             R15 2 0
      354 FORGLOOP                         R9 2 [inext] ; [-27]
      356 MOVE                             R11 R8
      357 MOVE                             R12 R7
      358 NAMECALL                         R9 R5 K62 ["run"]
      360 CALL                             R9 3 0
      361 GETIMPORT                        R9 K42 [print]
      363 LOADK                            R10 K63 ["----------------------------------"]
      364 CALL                             R9 1 0
      365 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETIMPORT                        R1 K4 [require]
        7 GETTABLEKS                       R2 R0 K5 ["getPluginParentInternal"]
        9 CALL                             R1 1 1
       10 GETIMPORT                        R2 K4 [require]
       12 GETTABLEKS                       R3 R0 K6 ["types"]
       14 CALL                             R2 1 1
       15 GETIMPORT                        R3 K9 [table.insert]
       17 DUPCLOSURE                       R4 K10 [PROTO_0]
       18 DUPCLOSURE                       R5 K11 [PROTO_1]
       19 DUPCLOSURE                       R6 K12 [PROTO_2]
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R0
       22 CAPTURE                          VAL R5
       23 CAPTURE                          VAL R3
       24 RETURN                           R6 1
