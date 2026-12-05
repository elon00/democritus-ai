import LeanVerify.Invariants
namespace LeanVerify
theorem democritus_ai_curve_price_nonzero (supply : Nat) :
    democritus_aiCurvePrice supply > 0 := by
  unfold democritus_aiCurvePrice democritus_aiInitialPrice
  omega

theorem democritus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : democritus_aiDisburse st caller amt = none := by
  simp [democritus_aiDisburse, hAuth]

theorem democritus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : democritus_aiDisburse st caller amt = none := by
  unfold democritus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
