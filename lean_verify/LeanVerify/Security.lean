import LeanVerify.Invariants
namespace LeanVerify
theorem tim_berners_lee_ai_curve_price_nonzero (supply : Nat) :
    tim_berners_lee_aiCurvePrice supply > 0 := by
  unfold tim_berners_lee_aiCurvePrice tim_berners_lee_aiInitialPrice
  omega

theorem tim_berners_lee_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : tim_berners_lee_aiDisburse st caller amt = none := by
  simp [tim_berners_lee_aiDisburse, hAuth]

theorem tim_berners_lee_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : tim_berners_lee_aiDisburse st caller amt = none := by
  unfold tim_berners_lee_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
