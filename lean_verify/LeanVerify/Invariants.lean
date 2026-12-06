import LeanVerify.Transitions
namespace LeanVerify
def tim_berners_lee_aiCurvePrice (supply : Nat) : Nat :=
  tim_berners_lee_aiInitialPrice + tim_berners_lee_aiSlope * supply
end LeanVerify
