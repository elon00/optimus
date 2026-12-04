import LeanVerify.Correctness
namespace LeanVerify
def optimusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (optimusMint optimusInit 2 (2 * optimusUnitCostWei)).isSome = true := by decide
example : optimusMint { optimusInit with locked := 2 } 1 optimusUnitCostWei = none := by decide
example : optimusAcceptOwner optimusInit 0 = none := by decide
end LeanVerify
