import LeanVerify.Security
namespace LeanVerify
theorem harbor_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : harborMint st amt val = some st') :
    st'.totalSupply <= harborMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold harborMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem harbor_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : harborMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold harborMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
