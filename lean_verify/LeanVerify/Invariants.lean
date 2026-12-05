import LeanVerify.Transitions
namespace LeanVerify
def pierre_laplace_aiCurvePrice (supply : Nat) : Nat :=
  pierre_laplace_aiInitialPrice + pierre_laplace_aiSlope * supply
end LeanVerify
