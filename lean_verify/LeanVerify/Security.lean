import LeanVerify.Invariants
namespace LeanVerify
theorem qec_martin_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qec_martinMint st amt val = none := by
  simp [qec_martinMint, hLock]

theorem qec_martin_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qec_martinUnitCostWei) : qec_martinMint st amt val = none := by
  unfold qec_martinMint
  simp [Nat.not_le_of_lt hUnder]

theorem qec_martin_zero_owner_rejected (st : ContractState) :
    qec_martinAcceptOwner st 0 = none := by
  simp [qec_martinAcceptOwner]
end LeanVerify
