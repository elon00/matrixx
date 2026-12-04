import LeanVerify.Invariants
namespace LeanVerify
theorem matrixx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : matrixxMint st amt val = none := by
  simp [matrixxMint, hLock]

theorem matrixx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * matrixxUnitCostWei) : matrixxMint st amt val = none := by
  unfold matrixxMint
  simp [Nat.not_le_of_lt hUnder]

theorem matrixx_zero_owner_rejected (st : ContractState) :
    matrixxAcceptOwner st 0 = none := by
  simp [matrixxAcceptOwner]
end LeanVerify
