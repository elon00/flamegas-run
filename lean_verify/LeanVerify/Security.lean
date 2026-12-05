import LeanVerify.Invariants
namespace LeanVerify
theorem flamegas_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flamegas_runMint st amt val = none := by
  simp [flamegas_runMint, hLock]

theorem flamegas_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flamegas_runUnitCostWei) : flamegas_runMint st amt val = none := by
  unfold flamegas_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem flamegas_run_zero_owner_rejected (st : ContractState) :
    flamegas_runAcceptOwner st 0 = none := by
  simp [flamegas_runAcceptOwner]
end LeanVerify
