---- MODULE Contract ----
\* sync: 7102563b347aa82b92ba7085a2cb8b41cd5a5263
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7102563
\* anchor accepted: verification/model.k:5@7102563
\* anchor post: verification/model.k:5@7102563
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {14,15,18,19,22,23}
Observed == {14,15,18,19,22,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7102563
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
