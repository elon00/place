import LeanVerify.Correctness
namespace LeanVerify
def placeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (placeMint placeInit 2 (2 * placeUnitCostWei)).isSome = true := by decide
example : placeMint { placeInit with locked := 2 } 1 placeUnitCostWei = none := by decide
example : placeAcceptOwner placeInit 0 = none := by decide
end LeanVerify
