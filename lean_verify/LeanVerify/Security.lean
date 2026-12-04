import LeanVerify.Invariants
namespace LeanVerify
theorem solari_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solariMint st amt val = none := by
  simp [solariMint, hLock]

theorem solari_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solariUnitCostWei) : solariMint st amt val = none := by
  unfold solariMint
  simp [Nat.not_le_of_lt hUnder]

theorem solari_zero_owner_rejected (st : ContractState) :
    solariAcceptOwner st 0 = none := by
  simp [solariAcceptOwner]
end LeanVerify
