import LeanVerify.Correctness
namespace LeanVerify
def pierre_laplace_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (pierre_laplace_aiDisburse pierre_laplace_aiInitReserve 7 200).isSome = true := by decide
example : pierre_laplace_aiDisburse pierre_laplace_aiInitReserve 9 200 = none := by decide
example : pierre_laplace_aiDisburse pierre_laplace_aiInitReserve 7 600 = none := by decide
end LeanVerify
