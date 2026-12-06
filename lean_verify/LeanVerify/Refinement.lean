import LeanVerify.Correctness
namespace LeanVerify
def tim_berners_lee_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (tim_berners_lee_aiDisburse tim_berners_lee_aiInitReserve 7 200).isSome = true := by decide
example : tim_berners_lee_aiDisburse tim_berners_lee_aiInitReserve 9 200 = none := by decide
example : tim_berners_lee_aiDisburse tim_berners_lee_aiInitReserve 7 600 = none := by decide
end LeanVerify
