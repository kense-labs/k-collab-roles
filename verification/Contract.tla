---- MODULE Contract ----
\* sync: 118ca5454f6cb3bc3af2ed87006e6f47854af1d8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@118ca54
\* anchor accepted: verification/model.k:5@118ca54
\* anchor post: verification/model.k:5@118ca54
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,9,10,13,14,15}
Observed == {5,9,10,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@118ca54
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
