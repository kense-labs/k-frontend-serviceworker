---- MODULE Contract ----
\* sync: f5b838adfb29fa0e4ef4f27f395da3c1e7fc2b6b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f5b838a
\* anchor accepted: verification/model.k:5@f5b838a
\* anchor post: verification/model.k:5@f5b838a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {14,15,18,19,22,23}
Observed == {14,15,18,19,22,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f5b838a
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
