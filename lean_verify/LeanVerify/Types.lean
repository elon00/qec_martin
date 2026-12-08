-- Grounded in qec_martin (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, quantum_ecc_add/message.rs)
namespace LeanVerify
def qec_martinUnitCostWei : Nat := 100000
def qec_martinMaxCap : Nat := 10000
def qec_martinDecimals : Nat := 9
inductive QecMartinErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
