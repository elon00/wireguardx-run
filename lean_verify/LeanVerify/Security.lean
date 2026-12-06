import LeanVerify.Invariants
namespace LeanVerify
theorem wireguardx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wireguardx_runMint st amt val = none := by
  simp [wireguardx_runMint, hLock]

theorem wireguardx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wireguardx_runUnitCostWei) : wireguardx_runMint st amt val = none := by
  unfold wireguardx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem wireguardx_run_zero_owner_rejected (st : ContractState) :
    wireguardx_runAcceptOwner st 0 = none := by
  simp [wireguardx_runAcceptOwner]
end LeanVerify
