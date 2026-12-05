import LeanVerify.Invariants
namespace LeanVerify
theorem bazaarx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bazaarx_runMint st amt val = none := by
  simp [bazaarx_runMint, hLock]

theorem bazaarx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bazaarx_runUnitCostWei) : bazaarx_runMint st amt val = none := by
  unfold bazaarx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem bazaarx_run_zero_owner_rejected (st : ContractState) :
    bazaarx_runAcceptOwner st 0 = none := by
  simp [bazaarx_runAcceptOwner]
end LeanVerify
