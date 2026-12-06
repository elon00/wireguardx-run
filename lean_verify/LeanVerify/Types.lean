-- Grounded in wireguardx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wireguardx_runUnitCostWei : Nat := 100000
def wireguardx_runMaxCap : Nat := 10000
def wireguardx_runDecimals : Nat := 18
inductive WireguardxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
