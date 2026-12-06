import LeanVerify.Invariants
namespace LeanVerify
theorem validus_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validus_kitMint st amt val = none := by
  simp [validus_kitMint, hLock]

theorem validus_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validus_kitUnitCostWei) : validus_kitMint st amt val = none := by
  unfold validus_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem validus_kit_zero_owner_rejected (st : ContractState) :
    validus_kitAcceptOwner st 0 = none := by
  simp [validus_kitAcceptOwner]
end LeanVerify
