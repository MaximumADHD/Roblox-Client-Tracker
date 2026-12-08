PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R5 R1 K3 ["Size"]
        9 GETTABLEKS                       R6 R2 K3 ["Size"]
       11 CALL                             R4 2 1
       12 GETTABLEKS                       R5 R2 K4 ["LeftWidthScale"]
       14 GETUPVAL                         R6 1
       15 GETTABLEKS                       R6 R6 K5 ["new"]
       17 CALL                             R6 0 1
       18 LOADNIL                          R7
       19 LOADNIL                          R8
       20 GETTABLEKS                       R9 R1 K6 ["LastUpdatedDate"]
       22 JUMPIFNOT                        R9 ; [+19]
       23 GETUPVAL                         R9 2
       24 GETTABLEKS                       R10 R1 K6 ["LastUpdatedDate"]
       26 LOADK                            R11 K7 ["LL"]
       27 NAMECALL                         R12 R3 K8 ["getLocale"]
       29 CALL                             R12 1 -1
       30 CALL                             R9 -1 1
       31 MOVE                             R7 R9
       32 GETUPVAL                         R11 3
       33 LOADK                            R12 K9 ["AssetPreview"]
       34 LOADK                            R13 K6 ["LastUpdatedDate"]
       35 DUPTABLE                         R14 K11 [{"date"}]
       36 SETTABLEKS                       R7 R14 K10 ["date"]
       38 NAMECALL                         R9 R3 K12 ["getProjectText"]
       40 CALL                             R9 5 1
       41 MOVE                             R8 R9
       42 LOADN                            R9 0
       43 LOADB                            R10 0
       44 GETTABLEKS                       R11 R1 K13 ["Voting"]
       46 JUMPIFNOT                        R11 ; [+18]
       47 GETTABLEKS                       R11 R1 K13 ["Voting"]
       49 GETTABLEKS                       R11 R11 K14 ["VoteCount"]
       51 JUMPIFEQKNIL                     R11 ; [+6]
       53 GETTABLEKS                       R11 R1 K13 ["Voting"]
       55 GETTABLEKS                       R9 R11 K14 ["VoteCount"]
       57 JUMP                             ; [+1]
       58 LOADN                            R9 0
       59 GETUPVAL                         R11 4
       60 GETTABLEKS                       R11 R11 K15 ["hasEnoughRatings"]
       62 MOVE                             R12 R9
       63 CALL                             R11 1 1
       64 MOVE                             R10 R11
       65 GETIMPORT                        R11 K19 [Enum.FillDirection.Horizontal]
       67 GETTABLEKS                       R12 R2 K20 ["VoteSpacingHorizontal"]
       69 GETTABLEKS                       R13 R1 K21 ["AbsoluteSize"]
       71 GETTABLEKS                       R13 R13 K22 ["X"]
       73 GETTABLEKS                       R14 R2 K23 ["MinBreakpointWidth"]
       75 JUMPIFNOTLT                      R13 R14 ; [+5]
       77 GETIMPORT                        R11 K25 [Enum.FillDirection.Vertical]
       79 GETTABLEKS                       R12 R2 K26 ["VoteSpacingVertical"]
       81 GETTABLEKS                       R13 R1 K13 ["Voting"]
       83 JUMPIFNOT                        R13 ; [+4]
       84 GETTABLEKS                       R13 R1 K13 ["Voting"]
       86 GETTABLEKS                       R13 R13 K27 ["CanVote"]
       88 MOVE                             R14 R13
       89 JUMPIFNOT                        R14 ; [+3]
       90 GETTABLEKS                       R15 R1 K28 ["IsUninstalledPlugin"]
       92 NOT                              R14 R15
       93 GETUPVAL                         R15 5
       94 GETTABLEKS                       R15 R15 K29 ["createElement"]
       96 GETUPVAL                         R16 6
       97 GETUPVAL                         R17 7
       98 DUPTABLE                         R18 K41 [{["AutomaticSize"], ["BackgroundColor"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Padding"], ["Position"], ["Size"], ["Spacing"] = 10, ["Style"] = "RoundBox"}]
       99 GETIMPORT                        R19 K43 [Enum.AutomaticSize.Y]
      101 SETTABLEKS                       R19 R18 K30 ["AutomaticSize"]
      103 GETTABLEKS                       R19 R2 K31 ["BackgroundColor"]
      105 SETTABLEKS                       R19 R18 K31 ["BackgroundColor"]
      107 GETIMPORT                        R19 K45 [Enum.HorizontalAlignment.Left]
      109 SETTABLEKS                       R19 R18 K32 ["HorizontalAlignment"]
      111 GETIMPORT                        R19 K25 [Enum.FillDirection.Vertical]
      113 SETTABLEKS                       R19 R18 K33 ["Layout"]
      115 GETTABLEKS                       R19 R1 K34 ["LayoutOrder"]
      117 SETTABLEKS                       R19 R18 K34 ["LayoutOrder"]
      119 GETTABLEKS                       R19 R2 K35 ["Padding"]
      121 SETTABLEKS                       R19 R18 K35 ["Padding"]
      123 GETTABLEKS                       R19 R1 K36 ["Position"]
      125 SETTABLEKS                       R19 R18 K36 ["Position"]
      127 SETTABLEKS                       R4 R18 K3 ["Size"]
      129 GETTABLEKS                       R19 R1 K46 ["WrapperProps"]
      131 CALL                             R17 2 1
      132 DUPTABLE                         R18 K53 [{"VoteBar", "VoteSeparator", "Favorites", "Separator", "PackageContainer", "ScriptsContainer"}]
      133 GETUPVAL                         R19 5
      134 GETTABLEKS                       R19 R19 K29 ["createElement"]
      136 GETUPVAL                         R20 6
      137 DUPTABLE                         R21 K54 [{"AutomaticSize", "LayoutOrder", "Size"}]
      138 GETIMPORT                        R22 K43 [Enum.AutomaticSize.Y]
      140 SETTABLEKS                       R22 R21 K30 ["AutomaticSize"]
      142 NAMECALL                         R22 R6 K55 ["getNextOrder"]
      144 CALL                             R22 1 1
      145 SETTABLEKS                       R22 R21 K34 ["LayoutOrder"]
      147 GETIMPORT                        R22 K58 [UDim2.fromScale]
      149 LOADN                            R23 1
      150 LOADN                            R24 0
      151 CALL                             R22 2 1
      152 SETTABLEKS                       R22 R21 K3 ["Size"]
      154 DUPTABLE                         R22 K60 [{"Left", "Right"}]
      155 GETTABLEKS                       R24 R1 K13 ["Voting"]
      157 JUMPIFNOT                        R24 ; [+115]
      158 GETUPVAL                         R23 5
      159 GETTABLEKS                       R23 R23 K29 ["createElement"]
      161 GETUPVAL                         R24 6
      162 DUPTABLE                         R25 K62 [{"AutomaticSize", "HorizontalAlignment", "Layout", "LayoutOrder", "Size", "Spacing", "VerticalAlignment"}]
      163 GETIMPORT                        R26 K64 [Enum.AutomaticSize.XY]
      165 SETTABLEKS                       R26 R25 K30 ["AutomaticSize"]
      167 GETIMPORT                        R26 K45 [Enum.HorizontalAlignment.Left]
      169 SETTABLEKS                       R26 R25 K32 ["HorizontalAlignment"]
      171 SETTABLEKS                       R11 R25 K33 ["Layout"]
      173 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      175 CALL                             R26 1 1
      176 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      178 GETIMPORT                        R26 K58 [UDim2.fromScale]
      180 MOVE                             R27 R5
      181 LOADN                            R28 0
      182 CALL                             R26 2 1
      183 SETTABLEKS                       R26 R25 K3 ["Size"]
      185 SETTABLEKS                       R12 R25 K37 ["Spacing"]
      187 GETIMPORT                        R26 K66 [Enum.VerticalAlignment.Center]
      189 SETTABLEKS                       R26 R25 K61 ["VerticalAlignment"]
      191 DUPTABLE                         R26 K68 [{"Votes", "VoteCount"}]
      192 JUMPIFNOT                        R10 ; [+36]
      193 GETTABLEKS                       R28 R1 K13 ["Voting"]
      195 JUMPIFNOT                        R28 ; [+33]
      196 GETUPVAL                         R27 5
      197 GETTABLEKS                       R27 R27 K29 ["createElement"]
      199 GETUPVAL                         R28 8
      200 DUPTABLE                         R29 K69 [{"AutomaticSize", "LayoutOrder", "Style", "Size", "Voting"}]
      201 GETIMPORT                        R30 K64 [Enum.AutomaticSize.XY]
      203 SETTABLEKS                       R30 R29 K30 ["AutomaticSize"]
      205 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      207 CALL                             R30 1 1
      208 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      210 GETTABLEKS                       R30 R2 K67 ["Votes"]
      212 SETTABLEKS                       R30 R29 K39 ["Style"]
      214 GETIMPORT                        R30 K70 [UDim2.new]
      216 LOADN                            R31 0
      217 LOADN                            R32 0
      218 LOADN                            R33 0
      219 LOADN                            R34 0
      220 CALL                             R30 4 1
      221 SETTABLEKS                       R30 R29 K3 ["Size"]
      223 GETTABLEKS                       R30 R1 K13 ["Voting"]
      225 SETTABLEKS                       R30 R29 K13 ["Voting"]
      227 CALL                             R27 2 1
      228 JUMP                             ; [+1]
      229 LOADNIL                          R27
      230 SETTABLEKS                       R27 R26 K67 ["Votes"]
      232 GETUPVAL                         R27 5
      233 GETTABLEKS                       R27 R27 K29 ["createElement"]
      235 GETUPVAL                         R28 9
      236 DUPTABLE                         R29 K74 [{"AutomaticSize", "LayoutOrder", "Style", "Text", "TextXAlignment", "TextTruncate"}]
      237 GETIMPORT                        R30 K64 [Enum.AutomaticSize.XY]
      239 SETTABLEKS                       R30 R29 K30 ["AutomaticSize"]
      241 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      243 CALL                             R30 1 1
      244 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      246 GETTABLEKS                       R30 R2 K14 ["VoteCount"]
      248 SETTABLEKS                       R30 R29 K39 ["Style"]
      250 GETUPVAL                         R30 4
      251 GETTABLEKS                       R30 R30 K75 ["getFormattedVoteNumberAndText"]
      253 MOVE                             R31 R9
      254 MOVE                             R32 R3
      255 LOADB                            R33 0
      256 LOADB                            R34 1
      257 CALL                             R30 4 1
      258 SETTABLEKS                       R30 R29 K71 ["Text"]
      260 GETIMPORT                        R30 K76 [Enum.TextXAlignment.Left]
      262 SETTABLEKS                       R30 R29 K72 ["TextXAlignment"]
      264 GETIMPORT                        R30 K78 [Enum.TextTruncate.AtEnd]
      266 SETTABLEKS                       R30 R29 K73 ["TextTruncate"]
      268 CALL                             R27 2 1
      269 SETTABLEKS                       R27 R26 K14 ["VoteCount"]
      271 CALL                             R23 3 1
      272 JUMP                             ; [+1]
      273 LOADNIL                          R23
      274 SETTABLEKS                       R23 R22 K44 ["Left"]
      276 JUMPIFNOT                        R14 ; [+122]
      277 GETUPVAL                         R23 5
      278 GETTABLEKS                       R23 R23 K29 ["createElement"]
      280 GETUPVAL                         R24 6
      281 DUPTABLE                         R25 K80 [{"AutomaticSize", "Size", "AnchorPoint", "Position", "Spacing", "Layout", "LayoutOrder", "VerticalAlignment"}]
      282 GETIMPORT                        R26 K64 [Enum.AutomaticSize.XY]
      284 SETTABLEKS                       R26 R25 K30 ["AutomaticSize"]
      286 GETIMPORT                        R26 K70 [UDim2.new]
      288 LOADN                            R27 0
      289 LOADN                            R28 0
      290 LOADN                            R29 0
      291 LOADN                            R30 0
      292 CALL                             R26 4 1
      293 SETTABLEKS                       R26 R25 K3 ["Size"]
      295 GETIMPORT                        R26 K82 [Vector2.new]
      297 LOADN                            R27 1
      298 LOADN                            R28 0
      299 CALL                             R26 2 1
      300 SETTABLEKS                       R26 R25 K79 ["AnchorPoint"]
      302 GETIMPORT                        R26 K58 [UDim2.fromScale]
      304 LOADN                            R27 1
      305 LOADN                            R28 0
      306 CALL                             R26 2 1
      307 SETTABLEKS                       R26 R25 K36 ["Position"]
      309 GETTABLEKS                       R26 R2 K83 ["AssetHeader"]
      311 GETTABLEKS                       R26 R26 K84 ["VoteSpacing"]
      313 SETTABLEKS                       R26 R25 K37 ["Spacing"]
      315 GETIMPORT                        R26 K19 [Enum.FillDirection.Horizontal]
      317 SETTABLEKS                       R26 R25 K33 ["Layout"]
      319 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      321 CALL                             R26 1 1
      322 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      324 GETIMPORT                        R26 K86 [Enum.VerticalAlignment.Top]
      326 SETTABLEKS                       R26 R25 K61 ["VerticalAlignment"]
      328 DUPTABLE                         R26 K89 [{"VoteUp", "VoteDown"}]
      329 GETUPVAL                         R27 5
      330 GETTABLEKS                       R27 R27 K29 ["createElement"]
      332 GETUPVAL                         R28 10
      333 DUPTABLE                         R29 K93 [{"CanVote", "LayoutOrder", "OnClick", "UserVote", "VoteType"}]
      334 SETTABLEKS                       R13 R29 K27 ["CanVote"]
      336 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      338 CALL                             R30 1 1
      339 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      341 GETTABLEKS                       R30 R0 K0 ["props"]
      343 GETTABLEKS                       R30 R30 K94 ["OnVoteUp"]
      345 SETTABLEKS                       R30 R29 K90 ["OnClick"]
      347 GETTABLEKS                       R30 R1 K13 ["Voting"]
      349 GETTABLEKS                       R30 R30 K91 ["UserVote"]
      351 SETTABLEKS                       R30 R29 K91 ["UserVote"]
      353 GETUPVAL                         R30 10
      354 GETTABLEKS                       R30 R30 K92 ["VoteType"]
      356 GETTABLEKS                       R30 R30 K95 ["UpVote"]
      358 SETTABLEKS                       R30 R29 K92 ["VoteType"]
      360 CALL                             R27 2 1
      361 SETTABLEKS                       R27 R26 K87 ["VoteUp"]
      363 GETUPVAL                         R27 5
      364 GETTABLEKS                       R27 R27 K29 ["createElement"]
      366 GETUPVAL                         R28 10
      367 DUPTABLE                         R29 K93 [{"CanVote", "LayoutOrder", "OnClick", "UserVote", "VoteType"}]
      368 SETTABLEKS                       R13 R29 K27 ["CanVote"]
      370 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      372 CALL                             R30 1 1
      373 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      375 GETTABLEKS                       R30 R0 K0 ["props"]
      377 GETTABLEKS                       R30 R30 K96 ["OnVoteDown"]
      379 SETTABLEKS                       R30 R29 K90 ["OnClick"]
      381 GETTABLEKS                       R30 R1 K13 ["Voting"]
      383 GETTABLEKS                       R30 R30 K91 ["UserVote"]
      385 SETTABLEKS                       R30 R29 K91 ["UserVote"]
      387 GETUPVAL                         R30 10
      388 GETTABLEKS                       R30 R30 K92 ["VoteType"]
      390 GETTABLEKS                       R30 R30 K97 ["DownVote"]
      392 SETTABLEKS                       R30 R29 K92 ["VoteType"]
      394 CALL                             R27 2 1
      395 SETTABLEKS                       R27 R26 K88 ["VoteDown"]
      397 CALL                             R23 3 1
      398 JUMP                             ; [+1]
      399 LOADNIL                          R23
      400 SETTABLEKS                       R23 R22 K59 ["Right"]
      402 CALL                             R19 3 1
      403 SETTABLEKS                       R19 R18 K47 ["VoteBar"]
      405 GETTABLEKS                       R20 R1 K49 ["Favorites"]
      407 JUMPIFNOT                        R20 ; [+12]
      408 GETUPVAL                         R19 5
      409 GETTABLEKS                       R19 R19 K29 ["createElement"]
      411 GETUPVAL                         R20 11
      412 DUPTABLE                         R21 K98 [{"LayoutOrder"}]
      413 NAMECALL                         R22 R6 K55 ["getNextOrder"]
      415 CALL                             R22 1 1
      416 SETTABLEKS                       R22 R21 K34 ["LayoutOrder"]
      418 CALL                             R19 2 1
      419 JUMP                             ; [+1]
      420 LOADNIL                          R19
      421 SETTABLEKS                       R19 R18 K48 ["VoteSeparator"]
      423 GETTABLEKS                       R20 R1 K49 ["Favorites"]
      425 JUMPIFNOT                        R20 ; [+181]
      426 GETUPVAL                         R19 5
      427 GETTABLEKS                       R19 R19 K29 ["createElement"]
      429 GETUPVAL                         R20 6
      430 DUPTABLE                         R21 K54 [{"AutomaticSize", "LayoutOrder", "Size"}]
      431 GETIMPORT                        R22 K43 [Enum.AutomaticSize.Y]
      433 SETTABLEKS                       R22 R21 K30 ["AutomaticSize"]
      435 NAMECALL                         R22 R6 K55 ["getNextOrder"]
      437 CALL                             R22 1 1
      438 SETTABLEKS                       R22 R21 K34 ["LayoutOrder"]
      440 GETIMPORT                        R22 K58 [UDim2.fromScale]
      442 LOADN                            R23 1
      443 LOADN                            R24 0
      444 CALL                             R22 2 1
      445 SETTABLEKS                       R22 R21 K3 ["Size"]
      447 DUPTABLE                         R22 K60 [{"Left", "Right"}]
      448 GETUPVAL                         R23 5
      449 GETTABLEKS                       R23 R23 K29 ["createElement"]
      451 GETUPVAL                         R24 6
      452 DUPTABLE                         R25 K62 [{"AutomaticSize", "HorizontalAlignment", "Layout", "LayoutOrder", "Size", "Spacing", "VerticalAlignment"}]
      453 GETIMPORT                        R26 K64 [Enum.AutomaticSize.XY]
      455 SETTABLEKS                       R26 R25 K30 ["AutomaticSize"]
      457 GETIMPORT                        R26 K45 [Enum.HorizontalAlignment.Left]
      459 SETTABLEKS                       R26 R25 K32 ["HorizontalAlignment"]
      461 SETTABLEKS                       R11 R25 K33 ["Layout"]
      463 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      465 CALL                             R26 1 1
      466 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      468 GETIMPORT                        R26 K58 [UDim2.fromScale]
      470 MOVE                             R27 R5
      471 LOADN                            R28 0
      472 CALL                             R26 2 1
      473 SETTABLEKS                       R26 R25 K3 ["Size"]
      475 SETTABLEKS                       R12 R25 K37 ["Spacing"]
      477 GETIMPORT                        R26 K66 [Enum.VerticalAlignment.Center]
      479 SETTABLEKS                       R26 R25 K61 ["VerticalAlignment"]
      481 DUPTABLE                         R26 K100 [{"FavoriteLabel"}]
      482 GETUPVAL                         R27 5
      483 GETTABLEKS                       R27 R27 K29 ["createElement"]
      485 GETUPVAL                         R28 9
      486 DUPTABLE                         R29 K74 [{"AutomaticSize", "LayoutOrder", "Style", "Text", "TextXAlignment", "TextTruncate"}]
      487 GETIMPORT                        R30 K64 [Enum.AutomaticSize.XY]
      489 SETTABLEKS                       R30 R29 K30 ["AutomaticSize"]
      491 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      493 CALL                             R30 1 1
      494 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      496 GETTABLEKS                       R30 R2 K101 ["InfoRow"]
      498 GETTABLEKS                       R30 R30 K102 ["TitleText"]
      500 SETTABLEKS                       R30 R29 K39 ["Style"]
      502 GETUPVAL                         R32 3
      503 LOADK                            R33 K9 ["AssetPreview"]
      504 LOADK                            R34 K49 ["Favorites"]
      505 NAMECALL                         R30 R3 K12 ["getProjectText"]
      507 CALL                             R30 4 1
      508 SETTABLEKS                       R30 R29 K71 ["Text"]
      510 GETIMPORT                        R30 K76 [Enum.TextXAlignment.Left]
      512 SETTABLEKS                       R30 R29 K72 ["TextXAlignment"]
      514 GETIMPORT                        R30 K78 [Enum.TextTruncate.AtEnd]
      516 SETTABLEKS                       R30 R29 K73 ["TextTruncate"]
      518 CALL                             R27 2 1
      519 SETTABLEKS                       R27 R26 K99 ["FavoriteLabel"]
      521 CALL                             R23 3 1
      522 SETTABLEKS                       R23 R22 K44 ["Left"]
      524 GETUPVAL                         R23 5
      525 GETTABLEKS                       R23 R23 K29 ["createElement"]
      527 GETUPVAL                         R24 6
      528 DUPTABLE                         R25 K103 [{"AutomaticSize", "AnchorPoint", "HorizontalAlignment", "Layout", "LayoutOrder", "Position", "Size", "VerticalAlignment"}]
      529 GETIMPORT                        R26 K64 [Enum.AutomaticSize.XY]
      531 SETTABLEKS                       R26 R25 K30 ["AutomaticSize"]
      533 GETIMPORT                        R26 K82 [Vector2.new]
      535 LOADN                            R27 1
      536 LOADN                            R28 0
      537 CALL                             R26 2 1
      538 SETTABLEKS                       R26 R25 K79 ["AnchorPoint"]
      540 GETIMPORT                        R26 K104 [Enum.HorizontalAlignment.Right]
      542 SETTABLEKS                       R26 R25 K32 ["HorizontalAlignment"]
      544 GETIMPORT                        R26 K19 [Enum.FillDirection.Horizontal]
      546 SETTABLEKS                       R26 R25 K33 ["Layout"]
      548 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      550 CALL                             R26 1 1
      551 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      553 GETIMPORT                        R26 K58 [UDim2.fromScale]
      555 LOADN                            R27 1
      556 LOADN                            R28 0
      557 CALL                             R26 2 1
      558 SETTABLEKS                       R26 R25 K36 ["Position"]
      560 GETIMPORT                        R26 K58 [UDim2.fromScale]
      562 SUBRK                            R27 K105 [1] R5
      563 LOADN                            R28 0
      564 CALL                             R26 2 1
      565 SETTABLEKS                       R26 R25 K3 ["Size"]
      567 GETIMPORT                        R26 K66 [Enum.VerticalAlignment.Center]
      569 SETTABLEKS                       R26 R25 K61 ["VerticalAlignment"]
      571 DUPTABLE                         R26 K106 [{"Favorites"}]
      572 GETUPVAL                         R27 5
      573 GETTABLEKS                       R27 R27 K29 ["createElement"]
      575 GETUPVAL                         R28 12
      576 GETUPVAL                         R29 13
      577 GETTABLEKS                       R29 R29 K107 ["JoinDictionaries"]
      579 DUPTABLE                         R30 K54 [{"AutomaticSize", "LayoutOrder", "Size"}]
      580 GETIMPORT                        R31 K108 [Enum.AutomaticSize.X]
      582 SETTABLEKS                       R31 R30 K30 ["AutomaticSize"]
      584 NAMECALL                         R31 R6 K55 ["getNextOrder"]
      586 CALL                             R31 1 1
      587 SETTABLEKS                       R31 R30 K34 ["LayoutOrder"]
      589 GETIMPORT                        R31 K110 [UDim2.fromOffset]
      591 LOADN                            R32 0
      592 LOADN                            R33 20
      593 CALL                             R31 2 1
      594 SETTABLEKS                       R31 R30 K3 ["Size"]
      596 GETTABLEKS                       R31 R1 K49 ["Favorites"]
      598 CALL                             R29 2 -1
      599 CALL                             R27 -1 1
      600 SETTABLEKS                       R27 R26 K49 ["Favorites"]
      602 CALL                             R23 3 1
      603 SETTABLEKS                       R23 R22 K59 ["Right"]
      605 CALL                             R19 3 1
      606 JUMP                             ; [+1]
      607 LOADNIL                          R19
      608 SETTABLEKS                       R19 R18 K49 ["Favorites"]
      610 GETTABLEKS                       R20 R1 K13 ["Voting"]
      612 JUMPIF                           R20 ; [+3]
      613 GETTABLEKS                       R20 R1 K49 ["Favorites"]
      615 JUMPIFNOT                        R20 ; [+18]
      616 GETTABLEKS                       R20 R1 K111 ["IsPackage"]
      618 JUMPIF                           R20 ; [+3]
      619 GETTABLEKS                       R20 R1 K112 ["HasScripts"]
      621 JUMPIFNOT                        R20 ; [+12]
      622 GETUPVAL                         R19 5
      623 GETTABLEKS                       R19 R19 K29 ["createElement"]
      625 GETUPVAL                         R20 11
      626 DUPTABLE                         R21 K98 [{"LayoutOrder"}]
      627 NAMECALL                         R22 R6 K55 ["getNextOrder"]
      629 CALL                             R22 1 1
      630 SETTABLEKS                       R22 R21 K34 ["LayoutOrder"]
      632 CALL                             R19 2 1
      633 JUMP                             ; [+1]
      634 LOADNIL                          R19
      635 SETTABLEKS                       R19 R18 K50 ["Separator"]
      637 GETTABLEKS                       R20 R1 K111 ["IsPackage"]
      639 JUMPIFNOT                        R20 ; [+186]
      640 GETUPVAL                         R19 5
      641 GETTABLEKS                       R19 R19 K29 ["createElement"]
      643 GETUPVAL                         R20 6
      644 DUPTABLE                         R21 K113 [{"AutomaticSize", "Layout", "LayoutOrder", "Spacing", "VerticalAlignment"}]
      645 GETIMPORT                        R22 K64 [Enum.AutomaticSize.XY]
      647 SETTABLEKS                       R22 R21 K30 ["AutomaticSize"]
      649 GETIMPORT                        R22 K19 [Enum.FillDirection.Horizontal]
      651 SETTABLEKS                       R22 R21 K33 ["Layout"]
      653 NAMECALL                         R22 R6 K55 ["getNextOrder"]
      655 CALL                             R22 1 1
      656 SETTABLEKS                       R22 R21 K34 ["LayoutOrder"]
      658 GETTABLEKS                       R22 R2 K101 ["InfoRow"]
      660 GETTABLEKS                       R22 R22 K114 ["ElementPadding"]
      662 SETTABLEKS                       R22 R21 K37 ["Spacing"]
      664 GETIMPORT                        R22 K86 [Enum.VerticalAlignment.Top]
      666 SETTABLEKS                       R22 R21 K61 ["VerticalAlignment"]
      668 DUPTABLE                         R22 K117 [{"PackageIconContainer", "TitleContainer"}]
      669 GETUPVAL                         R23 5
      670 GETTABLEKS                       R23 R23 K29 ["createElement"]
      672 GETUPVAL                         R24 6
      673 DUPTABLE                         R25 K118 [{"AutomaticSize", "Layout", "LayoutOrder", "Padding", "VerticalAlignment"}]
      674 GETIMPORT                        R26 K64 [Enum.AutomaticSize.XY]
      676 SETTABLEKS                       R26 R25 K30 ["AutomaticSize"]
      678 GETIMPORT                        R26 K19 [Enum.FillDirection.Horizontal]
      680 SETTABLEKS                       R26 R25 K33 ["Layout"]
      682 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      684 CALL                             R26 1 1
      685 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      687 DUPTABLE                         R26 K120 [{["Top"] = 2}]
      688 SETTABLEKS                       R26 R25 K35 ["Padding"]
      690 GETIMPORT                        R26 K66 [Enum.VerticalAlignment.Center]
      692 SETTABLEKS                       R26 R25 K61 ["VerticalAlignment"]
      694 DUPTABLE                         R26 K122 [{"PackageIcon"}]
      695 GETUPVAL                         R27 5
      696 GETTABLEKS                       R27 R27 K29 ["createElement"]
      698 GETUPVAL                         R28 14
      699 DUPTABLE                         R29 K123 [{"LayoutOrder", "Style"}]
      700 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      702 CALL                             R30 1 1
      703 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      705 GETTABLEKS                       R30 R2 K121 ["PackageIcon"]
      707 SETTABLEKS                       R30 R29 K39 ["Style"]
      709 CALL                             R27 2 1
      710 SETTABLEKS                       R27 R26 K121 ["PackageIcon"]
      712 CALL                             R23 3 1
      713 SETTABLEKS                       R23 R22 K115 ["PackageIconContainer"]
      715 GETUPVAL                         R23 5
      716 GETTABLEKS                       R23 R23 K29 ["createElement"]
      718 GETUPVAL                         R24 6
      719 DUPTABLE                         R25 K124 [{"AutomaticSize", "HorizontalAlignment", "Layout", "LayoutOrder", "Spacing"}]
      720 GETIMPORT                        R26 K64 [Enum.AutomaticSize.XY]
      722 SETTABLEKS                       R26 R25 K30 ["AutomaticSize"]
      724 GETIMPORT                        R26 K45 [Enum.HorizontalAlignment.Left]
      726 SETTABLEKS                       R26 R25 K32 ["HorizontalAlignment"]
      728 GETIMPORT                        R26 K25 [Enum.FillDirection.Vertical]
      730 SETTABLEKS                       R26 R25 K33 ["Layout"]
      732 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      734 CALL                             R26 1 1
      735 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      737 GETTABLEKS                       R26 R2 K101 ["InfoRow"]
      739 GETTABLEKS                       R26 R26 K125 ["DescriptionSpacing"]
      741 SETTABLEKS                       R26 R25 K37 ["Spacing"]
      743 DUPTABLE                         R26 K128 [{"UpdateableText", "LastUpdatedText"}]
      744 GETUPVAL                         R27 5
      745 GETTABLEKS                       R27 R27 K29 ["createElement"]
      747 GETUPVAL                         R28 9
      748 DUPTABLE                         R29 K74 [{"AutomaticSize", "LayoutOrder", "Style", "Text", "TextXAlignment", "TextTruncate"}]
      749 GETIMPORT                        R30 K64 [Enum.AutomaticSize.XY]
      751 SETTABLEKS                       R30 R29 K30 ["AutomaticSize"]
      753 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      755 CALL                             R30 1 1
      756 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      758 GETTABLEKS                       R30 R2 K101 ["InfoRow"]
      760 GETTABLEKS                       R30 R30 K102 ["TitleText"]
      762 SETTABLEKS                       R30 R29 K39 ["Style"]
      764 GETUPVAL                         R32 3
      765 LOADK                            R33 K9 ["AssetPreview"]
      766 LOADK                            R34 K129 ["Updateable"]
      767 NAMECALL                         R30 R3 K12 ["getProjectText"]
      769 CALL                             R30 4 1
      770 SETTABLEKS                       R30 R29 K71 ["Text"]
      772 GETIMPORT                        R30 K76 [Enum.TextXAlignment.Left]
      774 SETTABLEKS                       R30 R29 K72 ["TextXAlignment"]
      776 GETIMPORT                        R30 K78 [Enum.TextTruncate.AtEnd]
      778 SETTABLEKS                       R30 R29 K73 ["TextTruncate"]
      780 CALL                             R27 2 1
      781 SETTABLEKS                       R27 R26 K126 ["UpdateableText"]
      783 GETTABLEKS                       R28 R1 K6 ["LastUpdatedDate"]
      785 JUMPIFNOT                        R28 ; [+32]
      786 GETUPVAL                         R27 5
      787 GETTABLEKS                       R27 R27 K29 ["createElement"]
      789 GETUPVAL                         R28 9
      790 DUPTABLE                         R29 K74 [{"AutomaticSize", "LayoutOrder", "Style", "Text", "TextXAlignment", "TextTruncate"}]
      791 GETIMPORT                        R30 K64 [Enum.AutomaticSize.XY]
      793 SETTABLEKS                       R30 R29 K30 ["AutomaticSize"]
      795 NAMECALL                         R30 R6 K55 ["getNextOrder"]
      797 CALL                             R30 1 1
      798 SETTABLEKS                       R30 R29 K34 ["LayoutOrder"]
      800 GETTABLEKS                       R30 R2 K101 ["InfoRow"]
      802 GETTABLEKS                       R30 R30 K130 ["DescriptionText"]
      804 SETTABLEKS                       R30 R29 K39 ["Style"]
      806 SETTABLEKS                       R8 R29 K71 ["Text"]
      808 GETIMPORT                        R30 K76 [Enum.TextXAlignment.Left]
      810 SETTABLEKS                       R30 R29 K72 ["TextXAlignment"]
      812 GETIMPORT                        R30 K78 [Enum.TextTruncate.AtEnd]
      814 SETTABLEKS                       R30 R29 K73 ["TextTruncate"]
      816 CALL                             R27 2 1
      817 JUMP                             ; [+1]
      818 LOADNIL                          R27
      819 SETTABLEKS                       R27 R26 K127 ["LastUpdatedText"]
      821 CALL                             R23 3 1
      822 SETTABLEKS                       R23 R22 K116 ["TitleContainer"]
      824 CALL                             R19 3 1
      825 JUMP                             ; [+1]
      826 LOADNIL                          R19
      827 SETTABLEKS                       R19 R18 K51 ["PackageContainer"]
      829 GETTABLEKS                       R20 R1 K112 ["HasScripts"]
      831 JUMPIFNOT                        R20 ; [+125]
      832 GETUPVAL                         R19 5
      833 GETTABLEKS                       R19 R19 K29 ["createElement"]
      835 GETUPVAL                         R20 6
      836 DUPTABLE                         R21 K131 [{"AutomaticSize", "Layout", "LayoutOrder", "Spacing"}]
      837 GETIMPORT                        R22 K64 [Enum.AutomaticSize.XY]
      839 SETTABLEKS                       R22 R21 K30 ["AutomaticSize"]
      841 GETIMPORT                        R22 K19 [Enum.FillDirection.Horizontal]
      843 SETTABLEKS                       R22 R21 K33 ["Layout"]
      845 NAMECALL                         R22 R6 K55 ["getNextOrder"]
      847 CALL                             R22 1 1
      848 SETTABLEKS                       R22 R21 K34 ["LayoutOrder"]
      850 GETTABLEKS                       R22 R2 K101 ["InfoRow"]
      852 GETTABLEKS                       R22 R22 K114 ["ElementPadding"]
      854 SETTABLEKS                       R22 R21 K37 ["Spacing"]
      856 DUPTABLE                         R22 K135 [{"ScriptIcon", "ScriptText", "ScriptInfoIcon"}]
      857 GETUPVAL                         R23 5
      858 GETTABLEKS                       R23 R23 K29 ["createElement"]
      860 GETUPVAL                         R24 14
      861 DUPTABLE                         R25 K123 [{"LayoutOrder", "Style"}]
      862 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      864 CALL                             R26 1 1
      865 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      867 GETTABLEKS                       R26 R2 K136 ["ScriptArea"]
      869 GETTABLEKS                       R26 R26 K132 ["ScriptIcon"]
      871 SETTABLEKS                       R26 R25 K39 ["Style"]
      873 CALL                             R23 2 1
      874 SETTABLEKS                       R23 R22 K132 ["ScriptIcon"]
      876 GETUPVAL                         R23 5
      877 GETTABLEKS                       R23 R23 K29 ["createElement"]
      879 GETUPVAL                         R24 9
      880 DUPTABLE                         R25 K139 [{["AutomaticSize"], ["TextWrapped"] = False, ["Style"], ["LayoutOrder"], ["Text"]}]
      881 GETIMPORT                        R26 K64 [Enum.AutomaticSize.XY]
      883 SETTABLEKS                       R26 R25 K30 ["AutomaticSize"]
      885 GETTABLEKS                       R26 R2 K101 ["InfoRow"]
      887 GETTABLEKS                       R26 R26 K102 ["TitleText"]
      889 SETTABLEKS                       R26 R25 K39 ["Style"]
      891 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      893 CALL                             R26 1 1
      894 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      896 GETUPVAL                         R28 3
      897 LOADK                            R29 K9 ["AssetPreview"]
      898 LOADK                            R30 K140 ["ContainsScripts"]
      899 NAMECALL                         R26 R3 K12 ["getProjectText"]
      901 CALL                             R26 4 1
      902 SETTABLEKS                       R26 R25 K71 ["Text"]
      904 CALL                             R23 2 1
      905 SETTABLEKS                       R23 R22 K133 ["ScriptText"]
      907 GETUPVAL                         R23 5
      908 GETTABLEKS                       R23 R23 K29 ["createElement"]
      910 GETUPVAL                         R24 14
      911 DUPTABLE                         R25 K123 [{"LayoutOrder", "Style"}]
      912 NAMECALL                         R26 R6 K55 ["getNextOrder"]
      914 CALL                             R26 1 1
      915 SETTABLEKS                       R26 R25 K34 ["LayoutOrder"]
      917 GETTABLEKS                       R26 R2 K136 ["ScriptArea"]
      919 GETTABLEKS                       R26 R26 K134 ["ScriptInfoIcon"]
      921 SETTABLEKS                       R26 R25 K39 ["Style"]
      923 DUPTABLE                         R26 K143 [{"Tooltip", "HoverArea"}]
      924 GETUPVAL                         R27 5
      925 GETTABLEKS                       R27 R27 K29 ["createElement"]
      927 GETUPVAL                         R28 15
      928 DUPTABLE                         R29 K144 [{"AutomaticSize", "Text"}]
      929 GETIMPORT                        R30 K64 [Enum.AutomaticSize.XY]
      931 SETTABLEKS                       R30 R29 K30 ["AutomaticSize"]
      933 GETUPVAL                         R32 3
      934 LOADK                            R33 K9 ["AssetPreview"]
      935 LOADK                            R34 K145 ["HasScriptsTooltip"]
      936 NAMECALL                         R30 R3 K12 ["getProjectText"]
      938 CALL                             R30 4 1
      939 SETTABLEKS                       R30 R29 K71 ["Text"]
      941 CALL                             R27 2 1
      942 SETTABLEKS                       R27 R26 K141 ["Tooltip"]
      944 GETUPVAL                         R27 5
      945 GETTABLEKS                       R27 R27 K29 ["createElement"]
      947 GETUPVAL                         R28 16
      948 DUPTABLE                         R29 K148 [{["Cursor"] = "PointingHand"}]
      949 CALL                             R27 2 1
      950 SETTABLEKS                       R27 R26 K142 ["HoverArea"]
      952 CALL                             R23 3 1
      953 SETTABLEKS                       R23 R22 K134 ["ScriptInfoIcon"]
      955 CALL                             R19 3 1
      956 JUMP                             ; [+1]
      957 LOADNIL                          R19
      958 SETTABLEKS                       R19 R18 K52 ["ScriptsContainer"]
      960 CALL                             R15 3 -1
      961 RETURN                           R15 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["UI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R0 R0 K4 ["Parent"]
        9 GETIMPORT                        R1 K6 [require]
       11 GETTABLEKS                       R2 R0 K2 ["UI"]
       13 GETTABLEKS                       R2 R2 K7 ["Components"]
       15 GETTABLEKS                       R2 R2 K8 ["VoteButton"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K6 [require]
       20 GETTABLEKS                       R3 R0 K4 ["Parent"]
       22 GETTABLEKS                       R3 R3 K9 ["Roact"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K6 [require]
       27 GETTABLEKS                       R4 R0 K2 ["UI"]
       29 GETTABLEKS                       R4 R4 K10 ["ContextServices"]
       31 CALL                             R3 1 1
       32 GETTABLEKS                       R4 R3 K11 ["withContext"]
       34 GETIMPORT                        R5 K6 [require]
       36 GETTABLEKS                       R6 R0 K12 ["Resources"]
       38 CALL                             R5 1 1
       39 GETTABLEKS                       R6 R5 K13 ["LOCALIZATION_PROJECT_NAME"]
       41 GETIMPORT                        R7 K6 [require]
       43 GETTABLEKS                       R8 R0 K14 ["Util"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R7 K15 ["formatVoteNumber"]
       48 GETIMPORT                        R9 K6 [require]
       50 GETTABLEKS                       R10 R0 K14 ["Util"]
       52 GETTABLEKS                       R10 R10 K16 ["formatLocalDateTime"]
       54 CALL                             R9 1 1
       55 GETTABLEKS                       R10 R7 K17 ["Immutable"]
       57 GETTABLEKS                       R11 R7 K18 ["LayoutOrderIterator"]
       59 GETTABLEKS                       R12 R7 K19 ["prioritize"]
       61 GETIMPORT                        R13 K6 [require]
       63 GETTABLEKS                       R14 R0 K4 ["Parent"]
       65 GETTABLEKS                       R14 R14 K20 ["Dash"]
       67 CALL                             R13 1 1
       68 GETTABLEKS                       R14 R13 K21 ["join"]
       70 GETIMPORT                        R15 K6 [require]
       72 GETTABLEKS                       R16 R0 K2 ["UI"]
       74 GETTABLEKS                       R16 R16 K7 ["Components"]
       76 GETTABLEKS                       R16 R16 K22 ["HoverArea"]
       78 CALL                             R15 1 1
       79 GETIMPORT                        R16 K6 [require]
       81 GETTABLEKS                       R17 R0 K2 ["UI"]
       83 GETTABLEKS                       R17 R17 K7 ["Components"]
       85 GETTABLEKS                       R17 R17 K23 ["Image"]
       87 CALL                             R16 1 1
       88 GETIMPORT                        R17 K6 [require]
       90 GETTABLEKS                       R18 R0 K2 ["UI"]
       92 GETTABLEKS                       R18 R18 K7 ["Components"]
       94 GETTABLEKS                       R18 R18 K24 ["Pane"]
       96 CALL                             R17 1 1
       97 GETIMPORT                        R18 K6 [require]
       99 GETTABLEKS                       R19 R0 K2 ["UI"]
      101 GETTABLEKS                       R19 R19 K7 ["Components"]
      103 GETTABLEKS                       R19 R19 K25 ["Separator"]
      105 CALL                             R18 1 1
      106 GETIMPORT                        R19 K6 [require]
      108 GETTABLEKS                       R20 R0 K2 ["UI"]
      110 GETTABLEKS                       R20 R20 K7 ["Components"]
      112 GETTABLEKS                       R20 R20 K26 ["TextLabel"]
      114 CALL                             R19 1 1
      115 GETIMPORT                        R20 K6 [require]
      117 GETTABLEKS                       R21 R0 K2 ["UI"]
      119 GETTABLEKS                       R21 R21 K7 ["Components"]
      121 GETTABLEKS                       R21 R21 K27 ["Tooltip"]
      123 CALL                             R20 1 1
      124 GETIMPORT                        R21 K6 [require]
      126 GETTABLEKS                       R22 R0 K28 ["Wrappers"]
      128 GETTABLEKS                       R22 R22 K29 ["withAbsoluteSize"]
      130 CALL                             R21 1 1
      131 GETIMPORT                        R22 K6 [require]
      133 GETIMPORT                        R23 K1 [script]
      135 GETTABLEKS                       R23 R23 K4 ["Parent"]
      137 GETTABLEKS                       R23 R23 K30 ["Favorites"]
      139 CALL                             R22 1 1
      140 GETIMPORT                        R23 K6 [require]
      142 GETIMPORT                        R24 K1 [script]
      144 GETTABLEKS                       R24 R24 K4 ["Parent"]
      146 GETTABLEKS                       R24 R24 K31 ["Votes"]
      148 CALL                             R23 1 1
      149 GETTABLEKS                       R24 R2 K32 ["PureComponent"]
      151 LOADK                            R26 K33 ["AssetPreviewDetails"]
      152 NAMECALL                         R24 R24 K34 ["extend"]
      154 CALL                             R24 2 1
      155 DUPCLOSURE                       R25 K35 [PROTO_0]
      156 CAPTURE                          VAL R12
      157 CAPTURE                          VAL R11
      158 CAPTURE                          VAL R9
      159 CAPTURE                          VAL R6
      160 CAPTURE                          VAL R8
      161 CAPTURE                          VAL R2
      162 CAPTURE                          VAL R17
      163 CAPTURE                          VAL R14
      164 CAPTURE                          VAL R23
      165 CAPTURE                          VAL R19
      166 CAPTURE                          VAL R1
      167 CAPTURE                          VAL R18
      168 CAPTURE                          VAL R22
      169 CAPTURE                          VAL R10
      170 CAPTURE                          VAL R16
      171 CAPTURE                          VAL R20
      172 CAPTURE                          VAL R15
      173 SETTABLEKS                       R25 R24 K36 ["render"]
      175 MOVE                             R25 R4
      176 DUPTABLE                         R26 K39 [{"Localization", "Stylizer"}]
      177 GETTABLEKS                       R27 R3 K37 ["Localization"]
      179 SETTABLEKS                       R27 R26 K37 ["Localization"]
      181 GETTABLEKS                       R27 R3 K38 ["Stylizer"]
      183 SETTABLEKS                       R27 R26 K38 ["Stylizer"]
      185 CALL                             R25 1 1
      186 MOVE                             R26 R24
      187 CALL                             R25 1 1
      188 MOVE                             R24 R25
      189 MOVE                             R25 R21
      190 MOVE                             R26 R24
      191 CALL                             R25 1 -1
      192 RETURN                           R25 -1
