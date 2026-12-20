---- MODULE Contract ----
\* sync: d0d46acb31bdcd9294f424155734421ed660bcc8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d0d46ac
\* anchor accepted: verification/model.k:5@d0d46ac
\* anchor post: verification/model.k:5@d0d46ac
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d0d46ac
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
