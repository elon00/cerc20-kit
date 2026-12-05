import LeanVerify.Invariants
namespace LeanVerify
theorem cerc20_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerc20_kitMint st amt val = none := by
  simp [cerc20_kitMint, hLock]

theorem cerc20_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerc20_kitUnitCostWei) : cerc20_kitMint st amt val = none := by
  unfold cerc20_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem cerc20_kit_zero_owner_rejected (st : ContractState) :
    cerc20_kitAcceptOwner st 0 = none := by
  simp [cerc20_kitAcceptOwner]
end LeanVerify
