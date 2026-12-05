import LeanVerify.Invariants
namespace LeanVerify
theorem bazaarx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bazaarx_gateMint st amt val = none := by
  simp [bazaarx_gateMint, hLock]

theorem bazaarx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bazaarx_gateUnitCostWei) : bazaarx_gateMint st amt val = none := by
  unfold bazaarx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem bazaarx_gate_zero_owner_rejected (st : ContractState) :
    bazaarx_gateAcceptOwner st 0 = none := by
  simp [bazaarx_gateAcceptOwner]
end LeanVerify
