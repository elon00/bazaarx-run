import LeanVerify.Security
namespace LeanVerify
theorem bazaarx_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bazaarx_runMint st amt val = some st') :
    st'.totalSupply <= bazaarx_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bazaarx_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bazaarx_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bazaarx_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bazaarx_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
