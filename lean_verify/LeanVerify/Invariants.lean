import LeanVerify.Transitions
namespace LeanVerify
def lise_meitner_aiCurvePrice (supply : Nat) : Nat :=
  lise_meitner_aiInitialPrice + lise_meitner_aiSlope * supply
end LeanVerify
