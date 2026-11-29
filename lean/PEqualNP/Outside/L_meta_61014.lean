import PEqualNP.Library.LRAT.PromiseN
import PEqualNP.Outside.L_meta_61014P01
import PEqualNP.Outside.L_meta_61014P02
import PEqualNP.Outside.L_meta_61014P03
import PEqualNP.Outside.L_meta_61014P04
import PEqualNP.Outside.L_meta_61014P05
import PEqualNP.Outside.L_meta_61014P06
import PEqualNP.Outside.L_meta_61014P07
import PEqualNP.Outside.L_meta_61014P08
import PEqualNP.Outside.L_meta_61014P09
import PEqualNP.Outside.L_meta_61014P10
import PEqualNP.Outside.L_meta_61014P11
import PEqualNP.Outside.L_meta_61014P12
import PEqualNP.Outside.L_meta_61014P13
import PEqualNP.Outside.L_meta_61014P14
import PEqualNP.Outside.L_meta_61014P15
import PEqualNP.Outside.L_meta_61014P16
import PEqualNP.Outside.L_meta_61014P17
import PEqualNP.Outside.L_meta_61014P18
import PEqualNP.Outside.L_meta_61014P19
import PEqualNP.Outside.L_meta_61014P20
import PEqualNP.Outside.L_meta_61014P21
import PEqualNP.Outside.L_meta_61014P22
import PEqualNP.Outside.L_meta_61014P23
import PEqualNP.Outside.L_meta_61014P24
import PEqualNP.Outside.L_meta_61014P25
import PEqualNP.Outside.L_meta_61014P26
import PEqualNP.Outside.L_meta_61014P27
import PEqualNP.Outside.L_meta_61014P28
import PEqualNP.Outside.L_meta_61014P29
import PEqualNP.Outside.L_meta_61014P30
import PEqualNP.Outside.L_meta_61014P31
import PEqualNP.Outside.L_meta_61014P32
import PEqualNP.Outside.L_meta_61014P33
import PEqualNP.Outside.L_meta_61014P34
import PEqualNP.Outside.L_meta_61014P35
import PEqualNP.Outside.L_meta_61014P36
import PEqualNP.Outside.L_meta_61014P37
import PEqualNP.Outside.L_meta_61014P38
import PEqualNP.Outside.L_meta_61014P39
import PEqualNP.Outside.L_meta_61014P40
import PEqualNP.Outside.L_meta_61014P41
import PEqualNP.Outside.L_meta_61014P42
import PEqualNP.Outside.L_meta_61014P43
import PEqualNP.Outside.L_meta_61014P44
import PEqualNP.Outside.L_meta_61014P45
import PEqualNP.Outside.L_meta_61014P46
import PEqualNP.Outside.L_meta_61014P47
import PEqualNP.Outside.L_meta_61014P48
import PEqualNP.Outside.L_meta_61014P49

/-!
# An LRAT refutation, checked by the kernel

Split over part modules so that every file stays under 512 KiB.
-/

namespace PEqualNP.Library.LRAT.Cert
open PEqualNP.Library.LRAT PEqualNP.Library.LRAT.LinkN

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

/-- The formula, `enc2` itself. -/
def F : List (List ℕ) := enc2 (4 + 4) 6 (Promise.gMask 4 4 6126) (Promise.repRows 4 4)

theorem seg31 : ∀ a, EntriesSat a c_B31 → False :=
  checkLast_sound c_B31 15 c_S31 (by decide +kernel)

theorem unsat : ¬ FormulaSat F := fun ⟨a, ha⟩ =>
  seg31 a (seg30 a (seg29 a (seg28 a (seg27 a (seg26 a (seg25 a (seg24 a (seg23 a (seg22 a (seg21 a (seg20 a (seg19 a (seg18 a (seg17 a (seg16 a (seg15 a (seg14 a (seg13 a (seg12 a (seg11 a (seg10 a (seg9 a (seg8 a (seg7 a (seg6 a (seg5 a (seg4 a (seg3 a (seg2 a (seg1 a (seg0 a ha)))))))))))))))))))))))))))))))

end PEqualNP.Library.LRAT.Cert

theorem PEqualNP.Outside.L_meta_61014 : ¬ ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 6 ∧ PEqualNP.Represents.Represents (fun u v : Fin 4 => (6126 : ℕ).testBit (4 * u.val + v.val)) C :=
  PEqualNP.Library.LRAT.PromiseN.repN_lower_mask 4 4 6126 6 PEqualNP.Library.LRAT.Cert.unsat

