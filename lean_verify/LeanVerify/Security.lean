import LeanVerify.Invariants
namespace LeanVerify
theorem autofx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : autofx_runMint st amt val = none := by
  simp [autofx_runMint, hLock]

theorem autofx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * autofx_runUnitCostWei) : autofx_runMint st amt val = none := by
  unfold autofx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem autofx_run_zero_owner_rejected (st : ContractState) :
    autofx_runAcceptOwner st 0 = none := by
  simp [autofx_runAcceptOwner]
end LeanVerify
