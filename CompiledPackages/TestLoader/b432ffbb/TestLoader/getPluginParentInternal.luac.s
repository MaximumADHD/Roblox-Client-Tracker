MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Plugin"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestorWhichIsA"]
        6 CALL                             R0 2 1
        7 JUMPIFNOTEQKNIL                  R0 ; [+10]
        9 GETIMPORT                        R1 K1 [script]
       11 LOADK                            R3 K4 ["Packages"]
       12 NAMECALL                         R1 R1 K5 ["FindFirstAncestor"]
       14 CALL                             R1 2 1
       15 GETTABLEKS                       R1 R1 K6 ["Parent"]
       17 RETURN                           R1 1
       18 LOADK                            R3 K4 ["Packages"]
       19 LOADB                            R4 1
       20 NAMECALL                         R1 R0 K7 ["FindFirstChild"]
       22 CALL                             R1 3 1
       23 GETTABLEKS                       R1 R1 K6 ["Parent"]
       25 RETURN                           R1 1
