import LeanVerify.Transitions
namespace LeanVerify
def wireguardx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wireguardx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
