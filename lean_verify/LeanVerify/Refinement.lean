import LeanVerify.Correctness
namespace LeanVerify
def geoloc_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (geoloc_kitMint geoloc_kitInit 2 (2 * geoloc_kitUnitCostWei)).isSome = true := by decide
example : geoloc_kitMint { geoloc_kitInit with locked := 2 } 1 geoloc_kitUnitCostWei = none := by decide
example : geoloc_kitAcceptOwner geoloc_kitInit 0 = none := by decide
end LeanVerify
