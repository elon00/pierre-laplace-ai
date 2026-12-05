import LeanVerify.Invariants
namespace LeanVerify
theorem pierre_laplace_ai_curve_price_nonzero (supply : Nat) :
    pierre_laplace_aiCurvePrice supply > 0 := by
  unfold pierre_laplace_aiCurvePrice pierre_laplace_aiInitialPrice
  omega

theorem pierre_laplace_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : pierre_laplace_aiDisburse st caller amt = none := by
  simp [pierre_laplace_aiDisburse, hAuth]

theorem pierre_laplace_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : pierre_laplace_aiDisburse st caller amt = none := by
  unfold pierre_laplace_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
