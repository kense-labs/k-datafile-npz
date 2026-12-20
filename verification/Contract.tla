---- MODULE Contract ----
\* sync: e67fc3de8490e2c92706e165ae837c9f9e438bdd
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e67fc3d
\* anchor accepted: verification/model.k:5@e67fc3d
\* anchor post: verification/model.k:5@e67fc3d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,5}
Observed == {1,3,5}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e67fc3d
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
