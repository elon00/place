import LeanVerify.Security
namespace LeanVerify
theorem place_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : placeMint st amt val = some st') :
    st'.totalSupply <= placeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold placeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem place_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : placeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold placeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
