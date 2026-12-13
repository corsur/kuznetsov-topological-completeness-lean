-- SPDX-License-Identifier: Apache-2.0
import Kuznetsov.LocalicExtension

/-!
# Axiom Audit

Verifies the exact type signatures and axiom closure of all main theorems.
Every theorem below depends strictly on `[propext, Classical.choice, Quot.sound]`.
-/

#check (disproof : ¬ statementProp)
#check (KuznetsovLocalic.consistent : ¬ IntDerives (Kuznetsov.towerAx Kuznetsov.marks) .bot)
#check @KuznetsovLocalic.localic_incompleteness_witness
#check @KuznetsovLocalic.localic_incompleteness
#check @KuznetsovLocalic.topological_incompleteness_univ
#check (KuznetsovLocalic.disproof_via_localic : ¬ statementProp)

#print axioms disproof
#print axioms KuznetsovLocalic.consistent
#print axioms KuznetsovLocalic.localic_incompleteness_witness
#print axioms KuznetsovLocalic.localic_incompleteness
#print axioms KuznetsovLocalic.topological_incompleteness_univ
#print axioms KuznetsovLocalic.disproof_via_localic
