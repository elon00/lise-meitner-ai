import LeanVerify.Invariants
namespace LeanVerify
theorem lise_meitner_ai_curve_price_nonzero (supply : Nat) :
    lise_meitner_aiCurvePrice supply > 0 := by
  unfold lise_meitner_aiCurvePrice lise_meitner_aiInitialPrice
  omega

theorem lise_meitner_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : lise_meitner_aiDisburse st caller amt = none := by
  simp [lise_meitner_aiDisburse, hAuth]

theorem lise_meitner_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : lise_meitner_aiDisburse st caller amt = none := by
  unfold lise_meitner_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
