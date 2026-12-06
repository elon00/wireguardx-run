import LeanVerify.Correctness
namespace LeanVerify
def wireguardx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wireguardx_runMint wireguardx_runInit 2 (2 * wireguardx_runUnitCostWei)).isSome = true := by decide
example : wireguardx_runMint { wireguardx_runInit with locked := 2 } 1 wireguardx_runUnitCostWei = none := by decide
example : wireguardx_runAcceptOwner wireguardx_runInit 0 = none := by decide
end LeanVerify
