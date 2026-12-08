PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["component"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["mountFnFor"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 DUPTABLE                         R3 K4 [{["tier"] = 2}]
        9 CALL                             R1 2 -1
       10 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R5 0
        1 GETUPVAL                         R6 1
        2 JUMPIF                           R6 ; [+2]
        3 NEWTABLE                         R6 0 0
        5 MOVE                             R7 R0
        6 MOVE                             R8 R1
        7 MOVE                             R9 R2
        8 MOVE                             R10 R3
        9 MOVE                             R11 R4
       10 CALL                             R5 6 0
       11 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          VAL R1
        3 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["types"]
        7 CALL                             R0 1 1
        8 GETIMPORT                        R1 K1 [require]
       10 GETIMPORT                        R2 K3 [script]
       12 GETTABLEKS                       R2 R2 K5 ["state"]
       14 GETTABLEKS                       R2 R2 K6 ["Signals"]
       16 CALL                             R1 1 1
       17 GETIMPORT                        R2 K1 [require]
       19 GETIMPORT                        R3 K3 [script]
       21 GETTABLEKS                       R3 R3 K5 ["state"]
       23 GETTABLEKS                       R3 R3 K7 ["FastSignals"]
       25 CALL                             R2 1 1
       26 GETIMPORT                        R3 K1 [require]
       28 GETIMPORT                        R4 K3 [script]
       30 GETTABLEKS                       R4 R4 K8 ["runtime"]
       32 GETTABLEKS                       R4 R4 K9 ["Api"]
       34 CALL                             R3 1 1
       35 NEWTABLE                         R4 64 0
       37 GETIMPORT                        R5 K1 [require]
       39 GETIMPORT                        R6 K3 [script]
       41 GETTABLEKS                       R6 R6 K10 ["Debug"]
       43 CALL                             R5 1 1
       44 SETTABLEKS                       R5 R4 K10 ["Debug"]
       46 GETIMPORT                        R5 K1 [require]
       48 GETIMPORT                        R6 K3 [script]
       50 GETTABLEKS                       R6 R6 K11 ["monitor"]
       52 GETTABLEKS                       R6 R6 K12 ["Profiler"]
       54 CALL                             R5 1 1
       55 SETTABLEKS                       R5 R4 K12 ["Profiler"]
       57 GETIMPORT                        R5 K1 [require]
       59 GETIMPORT                        R6 K3 [script]
       61 GETTABLEKS                       R6 R6 K13 ["util"]
       63 GETTABLEKS                       R6 R6 K14 ["pretty"]
       65 CALL                             R5 1 1
       66 SETTABLEKS                       R5 R4 K14 ["pretty"]
       68 GETTABLEKS                       R5 R2 K15 ["createSignal"]
       70 SETTABLEKS                       R5 R4 K16 ["source"]
       72 GETTABLEKS                       R5 R2 K17 ["batch"]
       74 SETTABLEKS                       R5 R4 K17 ["batch"]
       76 GETTABLEKS                       R5 R1 K18 ["createEffect"]
       78 SETTABLEKS                       R5 R4 K19 ["rawCreateEffect"]
       80 GETTABLEKS                       R5 R3 K20 ["effect"]
       82 SETTABLEKS                       R5 R4 K20 ["effect"]
       84 GETIMPORT                        R5 K1 [require]
       86 GETIMPORT                        R6 K3 [script]
       88 GETTABLEKS                       R6 R6 K5 ["state"]
       90 GETTABLEKS                       R6 R6 K21 ["createStore"]
       92 CALL                             R5 1 1
       93 SETTABLEKS                       R5 R4 K22 ["store"]
       95 GETIMPORT                        R5 K1 [require]
       97 GETIMPORT                        R6 K3 [script]
       99 GETTABLEKS                       R6 R6 K5 ["state"]
      101 GETTABLEKS                       R6 R6 K23 ["StoreMatchers"]
      103 CALL                             R5 1 1
      104 SETTABLEKS                       R5 R4 K23 ["StoreMatchers"]
      106 GETTABLEKS                       R5 R3 K24 ["peek"]
      108 SETTABLEKS                       R5 R4 K24 ["peek"]
      110 GETIMPORT                        R5 K1 [require]
      112 GETIMPORT                        R6 K3 [script]
      114 GETTABLEKS                       R6 R6 K25 ["directStubs"]
      116 CALL                             R5 1 1
      117 SETTABLEKS                       R5 R4 K26 ["X"]
      119 GETTABLEKS                       R5 R3 K27 ["memo"]
      121 SETTABLEKS                       R5 R4 K27 ["memo"]
      123 GETTABLEKS                       R5 R3 K28 ["shallowEquals"]
      125 SETTABLEKS                       R5 R4 K28 ["shallowEquals"]
      127 GETTABLEKS                       R5 R3 K29 ["use"]
      129 SETTABLEKS                       R5 R4 K29 ["use"]
      131 GETTABLEKS                       R5 R3 K30 ["isStaticRead"]
      133 SETTABLEKS                       R5 R4 K30 ["isStaticRead"]
      135 GETTABLEKS                       R5 R3 K31 ["isConstGetter"]
      137 SETTABLEKS                       R5 R4 K31 ["isConstGetter"]
      139 GETTABLEKS                       R5 R3 K32 ["isCallable"]
      141 SETTABLEKS                       R5 R4 K32 ["isCallable"]
      143 GETTABLEKS                       R5 R3 K33 ["isStore"]
      145 SETTABLEKS                       R5 R4 K33 ["isStore"]
      147 GETTABLEKS                       R5 R3 K34 ["log"]
      149 SETTABLEKS                       R5 R4 K34 ["log"]
      151 GETTABLEKS                       R5 R3 K35 ["lighten"]
      153 SETTABLEKS                       R5 R4 K35 ["lighten"]
      155 GETTABLEKS                       R5 R3 K36 ["darken"]
      157 SETTABLEKS                       R5 R4 K36 ["darken"]
      159 GETTABLEKS                       R5 R3 K37 ["hueRotate"]
      161 SETTABLEKS                       R5 R4 K37 ["hueRotate"]
      163 GETTABLEKS                       R5 R3 K38 ["all"]
      165 SETTABLEKS                       R5 R4 K38 ["all"]
      167 GETTABLEKS                       R5 R3 K39 ["deep"]
      169 SETTABLEKS                       R5 R4 K39 ["deep"]
      171 GETTABLEKS                       R5 R3 K40 ["filter"]
      173 SETTABLEKS                       R5 R4 K40 ["filter"]
      175 GETTABLEKS                       R5 R3 K41 ["find"]
      177 SETTABLEKS                       R5 R4 K41 ["find"]
      179 GETTABLEKS                       R5 R3 K42 ["findIndex"]
      181 SETTABLEKS                       R5 R4 K42 ["findIndex"]
      183 GETTABLEKS                       R5 R3 K43 ["first"]
      185 SETTABLEKS                       R5 R4 K43 ["first"]
      187 GETTABLEKS                       R5 R3 K44 ["last"]
      189 SETTABLEKS                       R5 R4 K44 ["last"]
      191 GETTABLEKS                       R5 R3 K45 ["length"]
      193 SETTABLEKS                       R5 R4 K45 ["length"]
      195 GETTABLEKS                       R5 R3 K46 ["select"]
      197 SETTABLEKS                       R5 R4 K46 ["select"]
      199 GETTABLEKS                       R5 R3 K47 ["where"]
      201 SETTABLEKS                       R5 R4 K47 ["where"]
      203 GETTABLEKS                       R5 R3 K48 ["createDeferredEffect"]
      205 SETTABLEKS                       R5 R4 K48 ["createDeferredEffect"]
      207 GETTABLEKS                       R5 R3 K49 ["createRef"]
      209 SETTABLEKS                       R5 R4 K49 ["createRef"]
      211 GETTABLEKS                       R5 R3 K50 ["setRef"]
      213 SETTABLEKS                       R5 R4 K50 ["setRef"]
      215 GETTABLEKS                       R5 R3 K51 ["provide"]
      217 SETTABLEKS                       R5 R4 K51 ["provide"]
      219 GETTABLEKS                       R5 R3 K52 ["_registerProvider"]
      221 SETTABLEKS                       R5 R4 K52 ["_registerProvider"]
      223 GETTABLEKS                       R5 R3 K53 ["getChild"]
      225 SETTABLEKS                       R5 R4 K53 ["getChild"]
      227 GETTABLEKS                       R5 R3 K54 ["publish"]
      229 SETTABLEKS                       R5 R4 K54 ["publish"]
      231 GETTABLEKS                       R5 R3 K55 ["getOrder"]
      233 SETTABLEKS                       R5 R4 K55 ["getOrder"]
      235 GETTABLEKS                       R5 R3 K56 ["host"]
      237 SETTABLEKS                       R5 R4 K56 ["host"]
      239 GETIMPORT                        R5 K1 [require]
      241 GETIMPORT                        R6 K3 [script]
      243 GETTABLEKS                       R6 R6 K5 ["state"]
      245 GETTABLEKS                       R6 R6 K57 ["createProvider"]
      247 CALL                             R5 1 1
      248 SETTABLEKS                       R5 R4 K57 ["createProvider"]
      250 GETIMPORT                        R5 K1 [require]
      252 GETIMPORT                        R6 K3 [script]
      254 GETTABLEKS                       R6 R6 K58 ["imperative"]
      256 CALL                             R5 1 1
      257 SETTABLEKS                       R5 R4 K8 ["runtime"]
      259 GETTABLEKS                       R6 R5 K59 ["mountImperative"]
      261 SETTABLEKS                       R6 R4 K59 ["mountImperative"]
      263 GETIMPORT                        R6 K1 [require]
      265 GETIMPORT                        R7 K3 [script]
      267 GETTABLEKS                       R7 R7 K60 ["declarative"]
      269 CALL                             R6 1 1
      270 GETTABLEKS                       R7 R6 K26 ["X"]
      272 SETTABLEKS                       R7 R4 K60 ["declarative"]
      274 GETTABLEKS                       R7 R6 K61 ["mountDeclarative"]
      276 SETTABLEKS                       R7 R4 K61 ["mountDeclarative"]
      278 DUPCLOSURE                       R7 K62 [PROTO_0]
      279 CAPTURE                          VAL R5
      280 CAPTURE                          VAL R6
      281 SETTABLEKS                       R7 R4 K63 ["declarativeComponent"]
      283 GETIMPORT                        R7 K1 [require]
      285 GETIMPORT                        R8 K3 [script]
      287 GETTABLEKS                       R8 R8 K8 ["runtime"]
      289 GETTABLEKS                       R8 R8 K64 ["populateStyles"]
      291 CALL                             R7 1 1
      292 SETTABLEKS                       R7 R4 K64 ["populateStyles"]
      294 GETIMPORT                        R7 K1 [require]
      296 GETIMPORT                        R8 K3 [script]
      298 GETTABLEKS                       R8 R8 K8 ["runtime"]
      300 GETTABLEKS                       R8 R8 K65 ["applyStyleSheet"]
      302 CALL                             R7 1 1
      303 SETTABLEKS                       R7 R4 K65 ["applyStyleSheet"]
      305 DUPCLOSURE                       R7 K66 [PROTO_2]
      306 SETTABLEKS                       R7 R4 K67 ["createImperativeChild"]
      308 RETURN                           R4 1
