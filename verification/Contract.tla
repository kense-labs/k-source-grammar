---- MODULE Contract ----
\* sync: da37a0c7f735b16e7cefd42275c1a39cfad3285f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@da37a0c
\* anchor accepted: verification/model.k:5@da37a0c
\* anchor post: verification/model.k:5@da37a0c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,5,6,7,13,14,15,33,34,35,37,38,39,45,46,47,49,50,51,53,54,55,61,62,63}
Observed == {1,2,3,5,6,7,13,14,15,33,34,35,37,38,39,45,46,47,49,50,51,53,54,55,61,62,63}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@da37a0c
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
