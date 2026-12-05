import LeanVerify.Transitions
namespace LeanVerify
def democritus_aiCurvePrice (supply : Nat) : Nat :=
  democritus_aiInitialPrice + democritus_aiSlope * supply
end LeanVerify
