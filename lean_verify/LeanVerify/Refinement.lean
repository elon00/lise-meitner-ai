import LeanVerify.Correctness
namespace LeanVerify
def lise_meitner_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (lise_meitner_aiDisburse lise_meitner_aiInitReserve 7 200).isSome = true := by decide
example : lise_meitner_aiDisburse lise_meitner_aiInitReserve 9 200 = none := by decide
example : lise_meitner_aiDisburse lise_meitner_aiInitReserve 7 600 = none := by decide
end LeanVerify
