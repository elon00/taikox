import LeanVerify.Invariants
namespace LeanVerify
theorem taikox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taikoxMint st amt val = none := by
  simp [taikoxMint, hLock]

theorem taikox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taikoxUnitCostWei) : taikoxMint st amt val = none := by
  unfold taikoxMint
  simp [Nat.not_le_of_lt hUnder]

theorem taikox_zero_owner_rejected (st : ContractState) :
    taikoxAcceptOwner st 0 = none := by
  simp [taikoxAcceptOwner]
end LeanVerify
