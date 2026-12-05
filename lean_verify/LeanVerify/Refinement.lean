import LeanVerify.Correctness
namespace LeanVerify
def democritus_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (democritus_aiDisburse democritus_aiInitReserve 7 200).isSome = true := by decide
example : democritus_aiDisburse democritus_aiInitReserve 9 200 = none := by decide
example : democritus_aiDisburse democritus_aiInitReserve 7 600 = none := by decide
end LeanVerify
